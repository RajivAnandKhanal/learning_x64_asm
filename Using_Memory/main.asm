;# set the memory to take specific value

;# solution 1

.intel_syntax noprefix
.global _start
.text
_start:

lea rsp, [q1]

.data:
q1:
    .quad 0x375a02ffc0d713
    .quad 0xa4cdce6be1935500
    .quad 0x081cc7258d50c28b
    .long 0x1a1a1a

;#    Assuming q1 starts at address 0x1000, memory looks like this:
;#    Offset		Size		Value
;#    q1 + 0		8 bytes		0x00375a02ffc0d713
;#    q1 + 8		8 bytes		0xa4cdce6be1935500
;#    q1 + 16 	8 bytes 	0x081cc7258d50c28b
;#    q1 + 24 	4 bytes 	0x001a1a1a


;# Because x86-64 uses little-endian byte ordering, the first 8-byte value in stack is physically stored as:
;#   13 d7 c0 ff 02 5a 37 00