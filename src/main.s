/*
 * Proyecto: LED Blink en NUCLEO-L476RG
 * Descripción: Código en ensamblador que hace parpadear el LED LD2 (PB13)
 * Microcontrolador: STM32L476RG
 */

.syntax unified
.cpu cortex-m4
.thumb

/* Direcciones base de periféricos */
.equ RCC_BASE,          0x40021000
.equ GPIOB_BASE,        0x48000400

/* Registros RCC */
.equ RCC_AHB2ENR,       0x4C        /* AHB2 Peripheral Clock Enable Register */

/* Registros GPIO */
.equ GPIO_MODER,        0x00        /* GPIO Mode Register */
.equ GPIO_OTYPER,       0x04        /* GPIO Output Type Register */
.equ GPIO_OSPEEDR,      0x08        /* GPIO Output Speed Register */
.equ GPIO_PUPDR,        0x0C        /* GPIO Pull-up/Pull-down Register */
.equ GPIO_ODR,          0x14        /* GPIO Output Data Register */

/* Constantes */
.equ LED_PIN,           13          /* PB13 */
.equ DELAY_COUNT,       1000000     /* Ciclos de delay */

.section .text
.align 2
.global main
.type main, %function

main:
    /* Habilitar reloj para GPIOB (bit 1 en RCC_AHB2ENR) */
    ldr r0, =RCC_BASE
    ldr r1, [r0, #RCC_AHB2ENR]
    orr r1, r1, #(1 << 1)          /* Habilitar GPIOB (bit 1) */
    str r1, [r0, #RCC_AHB2ENR]

    /* Configurar PB13 como salida */
    ldr r0, =GPIOB_BASE
    
    /* Configurar MODER: PB13 como output (01 en bits 27:26) */
    ldr r2, [r0, #GPIO_MODER]
    bic r2, r2, #(3 << 26)          /* Limpiar bits 27:26 */
    orr r2, r2, #(1 << 26)          /* Configurar como salida (01) */
    str r2, [r0, #GPIO_MODER]
    
    /* Configurar OTYPER: salida push-pull (0 en bit 13) */
    ldr r2, [r0, #GPIO_OTYPER]
    bic r2, r2, #(1 << 13)
    str r2, [r0, #GPIO_OTYPER]
    
    /* Configurar OSPEEDR: velocidad baja (00 en bits 27:26) */
    ldr r2, [r0, #GPIO_OSPEEDR]
    bic r2, r2, #(3 << 26)
    str r2, [r0, #GPIO_OSPEEDR]
    
    /* Configurar PUPDR: sin pull-up/pull-down (00 en bits 27:26) */
    ldr r2, [r0, #GPIO_PUPDR]
    bic r2, r2, #(3 << 26)
    str r2, [r0, #GPIO_PUPDR]

    /* Bucle principal de parpadeo */
loop:
    /* Encender LED: escribir 1 en bit 13 del ODR */
    ldr r0, =GPIOB_BASE
    mov r1, #(1 << LED_PIN)
    str r1, [r0, #GPIO_ODR]
    
    /* Delay */
    ldr r2, =DELAY_COUNT
    bl delay
    
    /* Apagar LED: escribir 0 en bit 13 del ODR */
    ldr r0, =GPIOB_BASE
    mov r1, #0
    str r1, [r0, #GPIO_ODR]
    
    /* Delay */
    ldr r2, =DELAY_COUNT
    bl delay
    
    /* Repetir */
    b loop

/* Función de delay */
.align 2
.type delay, %function
delay:
    subs r2, r2, #1
    bne delay
    bx lr

.end
