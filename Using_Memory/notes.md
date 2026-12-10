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
