.global _start 

_start:
    ldr pc,=_reset_handler
    ldr pc,=_undefined_handler
    ldr pc,=_svc_handler
    ldr pc,=_prefetch_handler
    ldr pc,=_data_handler
    ldr pc,=_not_handler
    ldr pc,=_irq_handler
    ldr pc,=_fiq_handler
_svc_handler:
    ldr pc,=_svc_handler
_undefined_handler:    
    ldr pc,=_undefined_handler
_prefetch_handler:
    ldr pc,=_prefetch_handler
_data_handler:    
    ldr pc,=_data_handler
_not_handler:
    ldr pc,=_not_handler
_irq_handler:
    subs lr,lr,#4
    stmfd sp!,{r0-r12,lr}

    mrc p15,4,r1,c15,c0,0
    add r1,r1,#0x2000
    ldr r0,[r1,#0x0C]
    stmfd sp!,{r0,r1}

    cps #0x1F
    stmfd sp!,{lr}
    bl  system_interrupt_handler
    ldmfd sp!,{lr}

    cps #0x12
    ldmfd  sp!,{r0,r1}
    str  r0,[r1,#0x10]

    ldmfd sp!,{r0-r12,pc}^


_fiq_handler:
    ldr pc,=_fiq_handler
_reset_handler:
    cpsid i 
    mrc p15,0,r0,c1,c0,0
    bic r0,r0,#(1<<13)
    orr r0,r0,#(1<<12)
    mcr p15,0,r0,c1,c0,0

    cps #0x12
    ldr sp ,=0x82000000

    @ mrs r0 ,cpsr
    @ orr r0 ,r0,#(0x1F<<0)
    @ msr cpsr ,r0 
    cps #0x1F
    ldr sp , =0x84000000
    cpsie i 
    bl _init_bss

    b main
    bl enalbe_clock
    bl init_led
    bl led_on
    b  finished

_init_bss:
    ldr r0 , =__bss_start 
    ldr r1 , =__bss_end 
loop:
    mov r2, #0
    str r2,[r0]
    add r0,r0,#4
    cmp r0,r1 
    blt loop
    bx lr




led_on:
    ldr r0,=0x0209C000
    ldr r1,[r0]
    bic r1,r1,#(1<<3)
    str r1,[r0]
    bx lr 
led_off:
    ldr r0,=0x0209C000
    ldr r1,[r0]
    orr r1,r1,#(1<<3)
    str r1,[r0]
    bx lr     

asm_delay:
    ldr r0,=0x7FFFF
@ loop:
@     sub r0,r0,#1
@     cmp r0,#0
@     bgt loop
    bx lr     

init_led:
    ldr r0 ,=0x020E0068
    mov r1,#0x05
    str r1 ,[r0]

    ldr r0,=0x020E02F4
    ldr r1,=0x10B0
    str r1,[r0]

    ldr r0,=0x0209C004
    mov r1,#0
    orr r1,r1,#(1<<3)
    str r1,[r0]
    bx lr





enalbe_clock:
    mov r1 ,#0xFFFFFFFF
    
    ldr r0,=0x020c4068
    str r1,[r0]
    
    ldr r0,=0x020c406C
    str r1,[r0]
    
    ldr r0,=0x020C4070
    str r1,[r0]
    
    ldr r0,=0x020C4074
    str r1,[r0]
    
    ldr r0,=0x020C4078
    str r1,[r0]
    
    ldr r0,=0x020C407C
    str r1,[r0]    
    
    ldr r0,=0x020C4080
    str r1,[r0]        
    bx lr 


finished: 
    bl led_on
    bl asm_delay
    bl led_off
    bl asm_delay
     b finished




