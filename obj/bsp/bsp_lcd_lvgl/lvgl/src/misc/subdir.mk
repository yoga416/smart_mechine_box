################################################################################
# MRS Version: 1.9.1
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_anim.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_anim_timeline.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_area.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_async.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_bidi.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_color.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_fs.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_gc.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_ll.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_log.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_lru.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_math.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_mem.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_printf.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_style.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_style_gen.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_templ.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_timer.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_tlsf.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_txt.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_txt_ap.c \
../bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_utils.c 

OBJS += \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_anim.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_anim_timeline.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_area.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_async.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_bidi.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_color.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_fs.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_gc.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_ll.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_log.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_lru.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_math.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_mem.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_printf.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_style.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_style_gen.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_templ.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_timer.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_tlsf.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_txt.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_txt_ap.o \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_utils.o 

C_DEPS += \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_anim.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_anim_timeline.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_area.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_async.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_bidi.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_color.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_fs.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_gc.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_ll.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_log.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_lru.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_math.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_mem.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_printf.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_style.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_style_gen.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_templ.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_timer.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_tlsf.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_txt.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_txt_ap.d \
./bsp/bsp_lcd_lvgl/lvgl/src/misc/lv_utils.d 


# Each subdirectory must supply rules for building sources it contributes
bsp/bsp_lcd_lvgl/lvgl/src/misc/%.o: ../bsp/bsp_lcd_lvgl/lvgl/src/misc/%.c
	@	@	riscv-none-embed-gcc -march=rv32imacxw -mabi=ilp32 -msmall-data-limit=8 -msave-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -fno-common -Wunused -Wuninitialized  -g -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\Debug" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\LCD" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\TOUCH" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\SPI" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\General_File\driver\w25q" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\core" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\draw" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\extra" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\font" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\hal" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\misc" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl\lvgl\src\widgets" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_a7670c" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_battery_check" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_lcd_lvgl" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_max_30102" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_MLX_90614" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_rtc" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\bsp_tianwen" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\sht40" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\bsp\usart_wifi_esp" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\middlesware\CRC8" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\middlesware\MAX_30102_algorithm" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\middlesware\Ring_buffer" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\System" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\User" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\Core" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\User" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\Peripheral\inc" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\include" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\Common" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\GCC\RISC-V" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\GCC\RISC-V\chip_specific_extensions\RV32I_PFIC_no_extensions" -I"D:\Embedded_Systems_app_install\Academic_Project\Embedded_CodeSmartMedBox\SmartMedBox\SmartMedBox\FreeRTOS\portable\MemMang" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@

