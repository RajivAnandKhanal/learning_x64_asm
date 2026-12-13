;# output two strings in terminal
;# exit with code 99
;# then after that exit with code 0

.intel_syntax noprefix
.global _start
.text
_start:

mov rax, 1
mov rdi, 1
lea rsi, [stringdata1]
lea rdx, [stringdata1len]
syscall 

;# mov rdx, 60
;# xor rdi, rdi
;# syscall


mov rax, 1
mov rdi, 1
lea rsi, [stringdata2]
lea rdx, [stringdata2len]
syscall


mov rax, 60
mov rdi, 90
syscall


.data
stringdata1: .ascii "Hello from X64 AS\n"
stringdata1len= . - stringdata1

stringdata2: .ascii "Bye from X64 ASM\n"
stringdata2len= . - stringdata2