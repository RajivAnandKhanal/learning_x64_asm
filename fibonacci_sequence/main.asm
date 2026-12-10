.intel_syntax noprefix
.global _start
.text
_start:

mov rax, 0
mov rbx, rax       
inc rbx
add rbx, rax

mov rcx, rbx 
mov rdx, rcx
add rdx, rcx

mov r8, rdx
add r8, rcx

mov r9, r8
add r9, rdx

mov r10, r9
add r10, r8

#cont...