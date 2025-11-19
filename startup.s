.syntax unified
.cpu cortex-m3
.thumb

.global _start
.global Reset_Handler

.section .vectors, "a"
.word 0x20005000    
.word Reset_Handler     

.text
.thumb_func
Reset_Handler:
    bl main
1:  b 1b
