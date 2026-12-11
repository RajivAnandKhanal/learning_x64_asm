# How do we use our RAM if we used all of ours registers

```asm
.text
```

This `.text` tells the assembler that anything below that is treated as executable code.

```
.data
```

This `.data` tells assembler or linker that anything under data is actual data that we wanna put on the RAM.

---

A WORD is group of bits that computer treats as one unit.
how much bit is considered 1 word is entirely depends upon the comp. arch.

BUT IN x86 TERMINOLOGY `WORD` SPECIALLY MEANS 16 BITS

```
8 bits = 1 byte
16 bits = 2 bytes = WORD
32 bits = 4 bytes = DOUBLE WORD
64 bits = 8 bytes = QUARD WORD
```

### making custom register

syntax: `regname: .size` Eg: `reg16: .word`.

---

If we load effective address of `reg16` in `rax`  
since `rax` is 8 byte register and `reg16` isnot 8 byte (.word = 2bytes) then `rax` tries to grab anything to be complete 8 byte, anything means maybe from next memory address where `reg16` is stored
THIS STATEMENT IS CORRECT FOR `mov` BUT NOT FOR `lea` BECAUSE mov READS DATA AND lea CALCULATES THE ADDRESS. THOUGH reg16 MAYBE HOLDING 2 BYTE DATA BUT ITS ADDRESS IS STILL 64 BIT (8 BYTES) SO rax CAN EASILY HANDEL THAT ADDRESS

```asm
mov rax, [reg16]  <!--  => rax reads 2 bytes from reg16 and 6 bytes from address next to reg16 -->
lea rax, [reg16] <!-- => rax reads the 8 byte address of the reg16 -->
<!-- for the case reg16: .word -->
```
