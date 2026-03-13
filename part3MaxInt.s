.section .data

Numbers:
 .long 1
 .long 15
 .long 4
 .long 2
 .long 7
 .long 9
 .long 23
 .long 7
 .long 3
 .long 11
Array_length:
 .long 10 

.section .text
.globl _start

_start:

    mov $0, %ecx              

startLoop:
    cmp Array_length, %ecx
    jge endLoop

    mov Numbers(,%ecx,4), %ebx
    cmp %eax, %ebx
    jle skip

    mov %ebx, %eax

skip:
    inc %ecx
    jmp startLoop

endLoop:

    # exit syscall
    mov $60, %rax
    mov $0, %rdi
    syscall
.section .note.GNU-stack,"",@progbits
