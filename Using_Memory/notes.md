# How do we use our RAM if we used all of ours registers

```asm
.text
```

This `.text` tells the assembler that anything below that is treated as executable code. When the program runs, its code is mapped to RAM. It stores what the program does (eg-> \_start: )

```
.data
```

This `.data` tells assembler or linker that anything under data is actual data that we wanna put on the RAM. And is different from. It stores what the program is storing(eg-> global vars)

---

A WORD is group of bits that computer treats as one unit.
how much bit is considered 1 word is entirely depends upon the comp. arch.

BUT IN x86 TERMINOLOGY `WORD` SPECIALLY MEANS 16 BITS

```
8 bits = 1 byte
16 bits = 2 bytes = WORD		IN GNU Assembler(.word)
32 bits = 4 bytes = DOUBLE WORD		IN GNU Assmebler(.long)
64 bits = 8 bytes = QUARD WORD		IN GNU Assmeblet(.quard)
```

### making custom lable (refrencing to the ram OR creating a memory location in RAM that can be used via label)

syntax: `regname: .size` Eg: `reg16: .word 0xab`.

---

If we load effective address of `reg16` in `rax`  
since `rax` is 8 byte register and `reg16` isnot 8 byte (.word = 2bytes) then `rax` tries to grab anything to be complete 8 byte, anything means maybe from next memory address where `reg16` is stored
THIS STATEMENT IS CORRECT FOR `mov` BUT NOT FOR `lea` BECAUSE mov READS DATA AND lea CALCULATES THE ADDRESS. THOUGH reg16 MAYBE HOLDING 2 BYTE DATA BUT ITS ADDRESS IS STILL 64 BIT (8 BYTES) SO rax CAN EASILY HANDEL THAT ADDRESS

```asm
mov rax, [reg16]  <!--  => rax reads 2 bytes from reg16 and 6 bytes from address next to reg16 -->
lea rax, [reg16] <!-- => rax reads the 8 byte address of the reg16 -->
<!-- for the case reg16: .word -->
```

### Register Segments

| 64 bit | 32 bit | 16bit | 8bits |
| ------ | ------ | ----- | ----- |
| RAX    | EAX    | AX    | AH/AL |

---

### how data of custom label ( just memory address ) is stored in memory address

```asm
.data
reg17: .quad 0x0123456789abcdef
<!-- suppose reg17 has memory address of 0x403000 then ef is stored in 0x403000, cd is stored in 0x403001 and cont upto 8 bytes since reg17 is quad ie 8 byte custom register -->

<!-- this is same concept as how c's pointer points to first address of char -->
```

Adding 8 bytes to address of reg17 gives us the address of reg18 (if we made another custom register) example:

```asm
_start:
lea rax, [reg17]
<!-- this means go to reg17 and grab me the value stored in that register -->

add rax, 8
<!-- increase the rax by 8 bytes, now rax is pointing to reg18 -->

mov rbx, [rax]
<!-- this means go to rax and grab what is in it, rax gives the value of reg18 because we increased the rax by 8 bytes -->

<!-- we can get the only half of register value if we add only 4 bytes: pointer arithmetic in c  -->


.data

reg17: .quad 0x0123456789abcdef
reg18: .quad 0xbbbbbbbbbbbbbbbb
```

THE ABOVE EXAMPLE IS SAME AS POINTER ARITHMETIC IN C

### Adding data to custom made label

```asm

_start:
mov rax, 0x123456
<!-- move to rax -->

lea rbx, [mem]
<!-- add address of mem register into rbx -->

mov [mem], rax
<!-- derefrence the mem and add value of rax into mem -->

mov rcx, [mem]
<!-- rcx has the same data mem has ie data sent to mem via rax -->

.data
mem: .quad 0x0
```

### reserving specific bytes in memory via custom label

```asm
mem: .skip 1024 0xff
```

```text
It means:
mem: -> Defines a label representing the starting memory address.
.skip/.space -> Reserves a specified number of bytes in memory.
1024 -> Reserves 1024 bytes (1 KB).
0xff -> Fills those bytes with the value 0xFF (255 in decimal).
```
