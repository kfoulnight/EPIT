#ifndef _GPIO_H__
#define _GPIO_H__
#include"MCIMX6Y2.h"
typedef enum
{
    gpio_direction_input,
    gpio_direction_output
} gpio_direction_t;

typedef struct
{
    gpio_direction_t pin_direction;
    int default_vaule;
} gpio_config_t;

extern void init_gpio(GPIO_Type *gpio, int pin, gpio_config_t *config);
 
#endif