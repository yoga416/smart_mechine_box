################################################################################
# MRS Version: 1.9.1
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_disp.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_event.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_group.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_indev.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_indev_scroll.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_class.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_draw.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_pos.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_scroll.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_style.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_style_gen.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_tree.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_refr.c \
../bsp/bsp_lcd_lvgl/lvgl/src/core/lv_theme.c 

OBJS += \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_disp.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_event.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_group.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_indev.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_indev_scroll.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_class.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_draw.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_pos.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_scroll.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_style.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_style_gen.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_tree.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_refr.o \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_theme.o 

C_DEPS += \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_disp.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_event.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_group.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_indev.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_indev_scroll.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_class.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_draw.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_pos.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_scroll.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_style.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_style_gen.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_obj_tree.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_refr.d \
./bsp/bsp_lcd_lvgl/lvgl/src/core/lv_theme.d 


# Each subdirectory must supply rules for building sources it contributes
bsp/bsp_lcd_lvgl/lvgl/src/core/%.o: ../bsp/bsp_lcd_lvgl/lvgl/src/core/%.c
	@	@	riscv-none-embed-gcc -march=rv32imacxw -mabi=ilp32 -msmall-data-limit=8 -msave-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -fno-common -Wunused -Wuninitialized  -g -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\Debug" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\LCD" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\TOUCH" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\SPI" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\w25q" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\core" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\draw" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\extra" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\font" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\hal" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\misc" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\widgets" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_a7670c" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_battery_check" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_max_30102" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_MLX_90614" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_rtc" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_tianwen" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\sht40" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\usart_wifi_esp" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\middlesware\CRC8" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\middlesware\MAX_30102_algorithm" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\middlesware\Ring_buffer" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\System" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\User" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\Core" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\User" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\Peripheral\inc" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\include" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\Common" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\GCC\RISC-V" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\GCC\RISC-V\chip_specific_extensions\RV32I_PFIC_no_extensions" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\MemMang" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@

