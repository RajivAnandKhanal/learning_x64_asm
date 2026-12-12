.intel_syntax noprefix
.global _start
.text
_start

;# system call code goes in RAX 
;# RDI
;# RSI
;# RDX
;# RCX
;# R8
;# R9
;# additional args are put on the stack 

;# we use rax to specify which kernel function we are calling

mov rax, 1               ;# syscall for write(2)
mov rdi, 1               ;# first argument to write(2) syscall
lea rsi, [stringdata]    ;# second argument to write(2) syscall  
lea rdx, [stringdatalen] ;# third argument for write(2) syscall
syscall

mov rax, 60
mov rdi, 0
syscall       ;# this is exit syscall, prevents segmentation fault and exits with exit code 0 since rdi is set to 0 OR we can use xor rdi, rdi this also sets rdi = 0  

.data:
stringdata: .ascii "Hello World"
stringdatalen = . - stringdata    ;# the position we are in now ie at the end of the string, form that position we want to substract the memory address of stringdata from the end of it (end - mem. add. of stringdata) 
 