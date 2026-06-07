/**
 * @file lv_port_disp.c
 * @brief LVGL display port adaptation file - Connect LVGL drawing interface to LCD hardware
 */

/* Set this file name as "lv_port_disp.c" and define as "1" to enable */
#if 1

/*********************
 *      Header files
 *********************/
#include "lv_port_disp.h"
#include <stdbool.h>
#include "lcd.h"      // LCD display driver initialization, CS/RS control
#include "spi.h"      // SPI communication interface (data transfer)
#include "lvgl.h"     // LVGL graphics library header

/*********************
 *      Macro definitions
 *********************/
#define MY_DISP_HOR_RES    320   /* Display horizontal resolution (width), 320 pixels */
#define MY_DISP_VER_RES    480   /* Display vertical resolution (height), 480 pixels */

/**********************
 *      Type definitions
 **********************/

/**********************
 *    Static function declarations
 **********************/
static void disp_init(void);                                    /* Display initialization */
static void disp_flush(lv_disp_drv_t * disp_drv, const lv_area_t * area, lv_color_t * color_p);  /* Flush callback */

/**********************
 *    Static variables
 **********************/
volatile bool disp_flush_enabled = true;   /* Flush enable flag: true=allow flush, false=disable flush */

/**********************
 *    Global functions
 **********************/

/**
 * @brief LVGL display port initialization
 * @note  Initialize display hardware, register display resolution and flush callback with LVGL
 */
void lv_port_disp_init(void)
{
    /* 1. Initialize display hardware */
    disp_init();

    /* 2. Initialize display draw buffer */
    static lv_disp_draw_buf_t draw_buf_dsc;
    static lv_color_t buf_1[MY_DISP_HOR_RES * 8];               /* 8 lines (~5KB) — was *2 */
    lv_disp_draw_buf_init(&draw_buf_dsc, buf_1, NULL, MY_DISP_HOR_RES * 8);

    /* 3. Initialize display driver and register to LVGL */
    static lv_disp_drv_t disp_drv;
    lv_disp_drv_init(&disp_drv);                               /* Initialize display driver structure */

    disp_drv.hor_res = MY_DISP_HOR_RES;                        /* Set horizontal resolution */
    disp_drv.ver_res = MY_DISP_VER_RES;                        /* Set vertical resolution */
    disp_drv.flush_cb = disp_flush;                            /* Set flush callback */
    disp_drv.draw_buf = &draw_buf_dsc;                         /* Bind draw buffer */

    lv_disp_drv_register(&disp_drv);                           /* Register driver to LVGL */
}

/**
 * @brief Enable screen refresh, allow LVGL to flush display
 * @note  After calling this function, disp_flush() will execute LCD update operations
 */
void disp_enable_update(void)
{
    disp_flush_enabled = true;
}

/**
 * @brief Disable screen refresh, LVGL calls disp_flush without actual refresh
 * @note  Suitable for scenarios that need to temporarily stop display
 */
void disp_disable_update(void)
{
    disp_flush_enabled = false;
}

/**********************
 *    Static function implementation
 **********************/

/**
 * @brief Display initialization
 * @note  LCD initialization is done in main.c, this is just a placeholder
 */
static void disp_init(void)
{
    /* LCD initialization completed in main.c via LCD_Init(), no action needed here */
}

/**
 * @brief LVGL flush callback
 * @param disp_drv  LVGL display driver structure pointer
 * @param area      Area coordinates to refresh (top-left x1,y1 to bottom-right x2,y2)
 * @param color_p   Pointer to the color buffer to flush (RGB565 format)
 * @note  This function sends the color buffer drawn by LVGL to the LCD screen via SPI
 */
static void disp_flush(lv_disp_drv_t * disp_drv, const lv_area_t * area, lv_color_t * color_p)
{
    /* If flush is disabled, directly notify LVGL that flush is done and return */
    if(!disp_flush_enabled) {
        lv_disp_flush_ready(disp_drv);
        return;
    }

    int32_t x, y;                              /* Loop variables: x coordinate, y coordinate */
    uint16_t *color_16 = (uint16_t *)color_p;  /* Cast color buffer pointer to 16-bit RGB565 format */

    /* Set LCD window to the area that needs refreshing */
    LCD_SetWindows(area->x1, area->y1, area->x2, area->y2);

    /* Assert chip select (CS) to select LCD for data transfer */
    LCD_CS_CLR;
    /* Set register select (RS) high to indicate data (not command) is being sent */
    LCD_RS_SET;

    /* Iterate through all pixels in the refresh area */
    for(y = area->y1; y <= area->y2; y++) {           /* Row loop */
        for(x = area->x1; x <= area->x2; x++) {       /* Column loop */
            /* Send high 8 bits of color data (RGB565: R[4:0] + G[5:3]) */
            SPI_WriteByte(SPI1, (*color_16) >> 8);
            /* Send low 8 bits of color data (RGB565: G[2:0] + B[4:0]) */
            SPI_WriteByte(SPI1, (*color_16) & 0xFF);
            color_16++;                               /* Point to next pixel color */
        }
    }

    /* De-assert chip select (CS) to end data transfer */
    LCD_CS_SET;

    /* Notify LVGL that flush is complete, can proceed to render next frame */
    lv_disp_flush_ready(disp_drv);
}

#else /* To disable this file, change #if 1 above to #if 0 */

/* Empty typedef to avoid -Wpedantic warning */
typedef int keep_pedantic_happy;
#endif