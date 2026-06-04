################################################################################
# MRS Version: 1.9.1
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_arc.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_img.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_label.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_layer.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_line.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_mask.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_rect.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_transform.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_triangle.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_img_buf.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_img_cache.c \
../bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_img_decoder.c 

OBJS += \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_arc.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_img.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_label.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_layer.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_line.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_mask.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_rect.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_transform.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_triangle.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_img_buf.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_img_cache.o \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_img_decoder.o 

C_DEPS += \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_arc.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_img.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_label.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_layer.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_line.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_mask.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_rect.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_transform.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_draw_triangle.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_img_buf.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_img_cache.d \
./bsp/bsp_lcd_lvgl/lvgl/src/draw/lv_img_decoder.d 


# Each subdirectory must supply rules for building sources it contributes
bsp/bsp_lcd_lvgl/lvgl/src/draw/%.o: ../bsp/bsp_lcd_lvgl/lvgl/src/draw/%.c
	@	@	riscv-none-embed-gcc -march=rv32imacxw -mabi=ilp32 -msmall-data-limit=8 -msave-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -fno-common -Wunused -Wuninitialized  -g -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\Debug" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\LCD" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\TOUCH" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\SPI" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\w25q" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\core" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\draw" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\extra" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\font" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\hal" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\misc" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\widgets" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_a7670c" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_battery_check" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_max_30102" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_MLX_90614" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_rtc" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_tianwen" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\sht40" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\usart_wifi_esp" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\middlesware\CRC8" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\middlesware\MAX_30102_algorithm" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\middlesware\Ring_buffer" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\System" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\User" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\Core" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\User" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\Peripheral\inc" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\include" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\Common" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\GCC\RISC-V" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\GCC\RISC-V\chip_specific_extensions\RV32I_PFIC_no_extensions" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\MemMang" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@

