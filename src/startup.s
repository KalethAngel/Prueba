.syntax unified
.cpu cortex-m4
.thumb

/* Vector table */
.section .vectors, "a"
.align 2
.global vectors
.type vectors, %function

vectors:
    .word   0x20018000      /* Stack pointer */
    .word   main            /* Reset handler */
    .word   0               /* NMI handler */
    .word   0               /* Hard fault handler */
    .word   0               /* Memory management fault */
    .word   0               /* Bus fault */
    .word   0               /* Usage fault */
    .word   0               /* Reserved */
    .word   0               /* Reserved */
    .word   0               /* Reserved */
    .word   0               /* Reserved */
    .word   0               /* SVC handler */
    .word   0               /* Debug monitor */
    .word   0               /* Reserved */
    .word   0               /* PendSV */
    .word   0               /* SysTick */

