#ifndef _INTERRUPT_H__
#define _INTERRUPT_H__

typedef void (*irq_handler_t)(void);


extern void system_interrupt_register(irq_handler_t handler,int num);



extern  void system_interrupt_init(void);

#endif