#include "led.h"
#include "fsl_iomuxc.h"
#include "MCIMX6Y2.h"
#include "gpio.h"

void init_led(void)
{
    IOMUXC_SetPinMux(IOMUXC_GPIO1_IO03_GPIO1_IO03, 0);
    IOMUXC_SetPinConfig(IOMUXC_GPIO1_IO03_GPIO1_IO03, 0x10B0);
    // GPIO1->GDIR |= (1<<3);
    gpio_config_t t =
        {
            .default_vaule = 1,
            .pin_direction = gpio_direction_output};
    init_gpio(GPIO1, 3, &t);
}
void led_on(void)
{
    GPIO1->DR &= ~(1 << 3);
}
void led_off(void)
{
    GPIO1->DR |= (1 << 3);
}

void led_nor(void)
{
    GPIO1->DR ^= (1 << 3);
}