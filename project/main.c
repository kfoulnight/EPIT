#include "MCIMX6Y2.h"
#include "fsl_iomuxc.h"
#include "led.h"
#include "beep.h"
#include "key.h"
#include "core_ca7.h"
#include "interrupt.h"
#include "clock.h"
#include "epit.h"

void delay(unsigned int n)
{

    while (n--)
        ;
}
int main(void)
{
    init_clock();
    system_interrupt_init();
    // enable_clock();
    init_epit();
    init_led();
    // init_beep();
    init_key();

    // led_off();
    while (1)
    {
        // led_on();
        // delay(0x7FFFF);
        // led_off();

        // // // led_nor();
        // // beep_nor();
        // // delay(0x7FFFF);
        // // if(key_pressed())
        // // {
        // //     led_on();
        // //     beep_on();
        // delay(0x7FFFF);
        // }
        // else
        // {
        //     led_off();
        //     beep_off();
        //     delay(0x7FFFF);
        // }
    }
}
