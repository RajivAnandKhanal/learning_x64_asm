.intel_syntax noprefix
.global _start
.text
_start:

lea rsp, [mem]
;# this bascically means we are initilizing stack manually

lea rsi, [mem]
;# pointing rsi to beginning of memory

mov rax, 0x375a02ffc0d713

mov [rsi], rax
;# this copies the value in rax to memory location rsi is storing (rsi is bascically storing address of top of stack)

add rsi, 8
;# adding 8, gives new top of stack, since we stored 8 byte values in memory location rsi was pointing, we move to new/next memory location by adding 8

mov rax, 0xa4cdce6be1935500
mov [rsi], rax

add rsi, 8
mov rax, 0x081cc7258d50c28b
mov [rsi], rax

add rsi, 8
mov eax, 0x1a1a1a
mov [rsi], eax
;# if we had used rax, then rest of 5 bytes would be 00

;# security note: if we uesd the smaller subset like al then the upper value of rax is not automatically zeroed and may contain the data, so we need to explictily zero them 

.data:
mem: .skip 1024 0xff