/********************************** (C) COPYRIGHT *******************************
* File Name          : ch32v30x_it.c
* Author             : WCH
* Version            : V1.0.0
* Date               : 2024/03/05
* Description        : Main Interrupt Service Routines.
*********************************************************************************
* Copyright (c) 2021 Nanjing Qinheng Microelectronics Co., Ltd.
* Attention: This software (modified or not) and binary are used for 
* microcontroller manufactured by Nanjing Qinheng Microelectronics.
*******************************************************************************/
#include "ch32v30x_it.h"
#include "system.h"
#include "semphr.h"
#include "../bsp_rtc/bsp_rtc.h"
#include "../bsp/bsp_tianwen/bsp_tianwen_reg.h"
#include "app_task.h"

void NMI_Handler(void) __attribute__((interrupt("WCH-Interrupt-fast")));
//void HardFault_Handler(void) __attribute__((interrupt("WCH-Interrupt-fast")));


extern SemaphoreHandle_t xDMA_Sem; // DMA transfer completion semaphore
extern EventGroupHandle_t xEventGroup; // Event group
/*********************************************************************
 * @fn      NMI_Handler
 *
 * @brief   This function handles NMI exception.
 *
 * @return  none
 */
void NMI_Handler(void)
{
  while (1)
  {
  }
}

/*********************************************************************
 * @fn      HardFault_Handler
 *
 * @brief   This function handles Hard Fault exception.
 *
 * @return  none
 */
void HardFault_Handler(void)
{
    /* 1. Save key register values */
    uint32_t mepc, mcause, mtval, mstatus;
    uint32_t sp_val, ra_val;

    /* 2. Read CSR registers using RISC-V assembly */
    __asm volatile("csrr %0, mepc"     : "=r"(mepc));
    __asm volatile("csrr %0, mcause"   : "=r"(mcause));
    __asm volatile("csrr %0, mtval"    : "=r"(mtval));
    __asm volatile("csrr %0, mstatus"  : "=r"(mstatus));
    __asm volatile("mv %0, sp"         : "=r"(sp_val));
    __asm volatile("mv %0, ra"         : "=r"(ra_val));

    /* 3. Print fault context */
    printf("\r\n========================================\r\n");
    printf("[CRITICAL] !!! HardFault Detected !!!\r\n");
    printf("========================================\r\n");
    printf("MEPC    (Crash PC)   : 0x%08lX\r\n", mepc);
    printf("MCAUSE  (Reason)     : 0x%08lX\r\n", mcause);
    printf("MTVAL   (Fault Addr) : 0x%08lX\r\n", mtval);
    printf("MSTATUS (Status)     : 0x%08lX\r\n", mstatus);
    printf("SP      (Stack Ptr)  : 0x%08lX\r\n", sp_val);
    printf("RA      (Return Addr): 0x%08lX\r\n", ra_val);
    printf("========================================\r\n");

    /* 4. Attempt readable decoding of MCAUSE */
    {
        uint32_t exception_code = mcause & 0x1F;  // Lower 5 bits = exception code
        uint32_t is_interrupt   = (mcause >> 31) & 1;
        printf("[Decode] Type: %s, Code: %lu", is_interrupt ? "Interrupt" : "Exception", exception_code);
        if (!is_interrupt) {
            static const char *exc_names[] = {
                "Instruction address misaligned",
                "Instruction access fault",
                "Illegal instruction",
                "Breakpoint",
                "Load address misaligned",
                "Load access fault",
                "Store/AMO address misaligned",
                "Store/AMO access fault",
                "Environment call from U-mode",
                "Environment call from S-mode",
                "Reserved", "Reserved",
                "Environment call from M-mode",
                "Instruction page fault",
                "Load page fault",
                "Reserved",
                "Reserved"
            };
            if (exception_code < 16 && exc_names[exception_code])
                printf(" => %s", exc_names[exception_code]);
        }
        printf("\r\n");
    }

    /* 5. Attempt to get and print the name of the currently running FreeRTOS task */
    /* Note: Memory corruption due to out-of-bounds access can damage FreeRTOS kernel data structures,
       causing pcTaskGetName to behave unexpectedly and potentially print garbage.
       If the previous line prints garbage, uncomment the following line for debugging */
    if (xTaskGetSchedulerState() != taskSCHEDULER_NOT_STARTED)
    {
        printf("[Debug] Current Task: %s\r\n", pcTaskGetName(NULL));
    }

    printf("System halted. Please check the logs above.\r\n");

    /* 6. Infinite loop to halt the chip */
    while (1)
    {
        /* Toggle LED, or add a simple blink code, e.g.:
           GPIOA->out ^= (1<<0); // Pseudo-code, modify according to actual pin
           for(volatile int i=0; i<1000000; i++); // Simple delay
        */
    }
}



void  TIM2_IRQHandler(void) __attribute__((interrupt("WCH-Interrupt-fast")));
void TIM2_IRQHandler(void)
{
  if(TIM_GetITStatus(TIM2, TIM_IT_Update) != RESET)
  {
    // Clear interrupt flag in ISR
    TIM_ClearITPendingBit(TIM2, TIM_IT_Update);
  }
}

// �����ⲿ�� RTOS ���
extern EventGroupHandle_t xEventGroup;
extern SemaphoreHandle_t xSem_MAX30102_Exti;

// Event bit definitions, ensure consistency with definitions in app_task
#define EVENT_SENSOR_DATA_READY (1 << 0)


/* ================= MAX30102 EXTI9_5 interrupt handler ================= */
void EXTI9_5_IRQHandler(void) __attribute__((interrupt("WCH-Interrupt-fast")));
void EXTI9_5_IRQHandler(void)
{
    // Track whether a higher priority task has been woken for unified context switching
    BaseType_t xHigherPriorityTaskWoken = pdFALSE;
    BaseType_t xTaskWoken = pdFALSE;

    // Check whether EXTI_Line6 (MAX30102 interrupt) triggered the interrupt
    if (EXTI_GetITStatus(EXTI_Line6) != RESET)
    {
        // 1. Clear interrupt pending flag
        EXTI_ClearITPendingBit(EXTI_Line6);

        // 2. Safety check: ensure FreeRTOS scheduler is running
        if (xTaskGetSchedulerState() == taskSCHEDULER_RUNNING)
        {
            // --- Method A: Set event group flag ---
            if (xEventGroup != NULL) {
                xEventGroupSetBitsFromISR(xEventGroup, EVENT_SENSOR_DATA_READY, &xTaskWoken);
                // If method A woke a higher priority task, register it
                if (xTaskWoken == pdTRUE) xHigherPriorityTaskWoken = pdTRUE;
            }

            // --- Release binary semaphore for sensor B ---
            if (xSem_MAX30102_Exti != NULL) {
                xTaskWoken = pdFALSE; // Clear local variable
                xSemaphoreGiveFromISR(xSem_MAX30102_Exti, &xTaskWoken);
                // If method B woke a higher priority task, register it
                if (xTaskWoken == pdTRUE) xHigherPriorityTaskWoken = pdTRUE;
            }
        }
    }

    if (xHigherPriorityTaskWoken == pdTRUE)
    {
        portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
    }
}

//RTC interrupt handler
 void RTC_IRQHandler(void) __attribute__((interrupt("WCH-Interrupt-fast")));

void RTC_IRQHandler(void) {
    // Alarm interrupt
    if (RTC_GetITStatus(RTC_IT_ALR) != RESET) {

        // 1. Execute alarm logic
        // Medicine time reached: execute reminder logic, buzzer, LED, send message to app_task.c
        APP_LOG("Alarm Triggered! Time to take your medicine!\r\n");
        // Send command to app_task.c via queue
        Tianwen_Packet_t tianwen_packet;
        tianwen_packet.id = CMD_TX_ALARM_TIME_UP; // You can customize a new command, e.g. CMD_MED_REMINDER
        tianwen_packet.data_len = 0; // No additional data (empty frame)
        xQueueSendFromISR(sendtianwenQueue, &tianwen_packet, NULL);
        
        RTC_TimeTypeDef current_time;
        BSP_RTC_GetDateTime(&current_time); // Get current time
        // Display on console, or send to app_task.c for OLED display
         APP_LOG("Current Time: %04d-%02d-%02d %02d:%02d:%02d\r\n",
                current_time.year, current_time.month, current_time.day,
                current_time.hour, current_time.min, current_time.sec);
         // 2. Set the next alarm time for cyclic reminder
        BSP_RTC_UpdateNextAlarm();

        // 3. Clear status flag
        RTC_ClearITPendingBit(RTC_IT_ALR);
        RTC_WaitForLastTask();
    }

    // Second interrupt
    if (RTC_GetITStatus(RTC_IT_SEC) != RESET) {
        RTC_ClearITPendingBit(RTC_IT_SEC);
        // Update time display every 5 seconds, or send to app_task.c for OLED display
        // RTC_TimeTypeDef current_time;
        // BSP_RTC_GetDateTime(&current_time); // ��ȡ��ǰʱ��
        // APP_LOG("Current Time: %04d-%02d-%02d %02d:%02d:%02d\r\n",
        //         current_time.year, current_time.month, current_time.day,
        //         current_time.hour, current_time.min, current_time.sec);
        RTC_WaitForLastTask();
    }
}

//����ͨ�Ŵ����жϷ�����
void USART3_IRQHandler(void) __attribute__((interrupt("WCH-Interrupt-fast")));
// �����Ǹ����У�ȷ�����Ѿ����������ﱻ xQueueCreate ��ʼ������
extern QueueHandle_t CmdQueue; // ����ͨ��ָ�����

// USART3 �жϷ�����
void USART3_IRQHandler(void)
{
    uint8_t rx_data;
    // ���ڱ���Ƿ���Ҫ���������л�
    BaseType_t xHigherPriorityTaskWoken = pdFALSE;

    // �ж��Ƿ��ǽ��շǿ��ж� (RXNE)
    if(USART_GetITStatus(USART3, USART_IT_RXNE) != RESET)
    {
        // 1. ��ȡ���յ����ֽڣ���ȡ DR �Ĵ������Զ���� RXNE ��־λ��
        rx_data = (uint8_t)USART_ReceiveData(USART3);

        // 2. �����ݷ��͵� FreeRTOS ������
        // ע�⣺�ж�����Բ����� xQueueSend�������� xQueueSendFromISR
        if(CmdQueue != NULL)
        {
            xQueueSendFromISR(CmdQueue, &rx_data, &xHigherPriorityTaskWoken);
        }

        // ����������ֶ���һ���жϱ�־λ
        USART_ClearITPendingBit(USART3, USART_IT_RXNE);
    }

    // 3. FreeRTOS �ؼ�һ��������ո���ӵ����ݻ�����һ�������ȼ����񣨱�������һֱ�����ȴ����ݵ����ʽ������񣩣�
    // ��ô�˳��жϺ����̽���������ȣ���֤ʵʱ�ԡ�
    portYIELD_FROM_ISR(xHigherPriorityTaskWoken);

}

/* xTask: ��������������� */
/* pcTaskName: ����������������� */
void vApplicationStackOverflowHook(TaskHandle_t xTask, char *pcTaskName)
{
    /* ���������е����˵����ջ�Ѿ����� */

    // 1. �����������һ���ϵ㣬�������
    // 2. ���ڴ�ӡ��˭����
    APP_LOG("Stack Overflow in task: %s\r\n", pcTaskName);

    // 3. ������ѭ������ֹ��������
    while(1);
}

/**
 * @brief  PD13 �жϷ�������������԰棩
 */
void EXTI15_10_IRQHandler(void) __attribute__((interrupt("WCH-Interrupt-fast")));

void EXTI15_10_IRQHandler(void)
{
    if (EXTI_GetITStatus(EXTI_Line13) != RESET)
    {
        // ������ʱ���������޲��ԣ���ʽ��Ŀ�Ͻ����ж�����ʱ��
        for(volatile uint32_t i=0; i<80000; i++);

        if (GPIO_ReadInputDataBit(GPIOD, GPIO_Pin_13) == 0)
        {

            /*���浱ǰ�û�����*/
            SystemData_Save_To_Flash_ByUser(g_current_active_user_id);


             // 1. �л��û� (���� MAX_USER Ϊ 3��֧�� 0, 1, 2 ѭ��)
            g_current_active_user_id = (g_current_active_user_id + 1) % 3;

            APP_LOG("Switched to user ID: %d\r\n", g_current_active_user_id);

             // 2. ���½�����ʾ��ͨ������ȫ�� UI ���ݽṹ�ı�־λ���ý�������֪��Ҫˢ���ˣ�
           g_ui_data[g_current_active_user_id].update_flags |= UI_FLAG_USER_STEP;

            // 3. �����Զ����棺���������̰ѵ�ǰ�˵�����д���������� Flash ����
            //SystemData_Save_To_Flash_ByUser(g_current_active_user_id);
        }

        EXTI_ClearITPendingBit(EXTI_Line13);
    }
}

