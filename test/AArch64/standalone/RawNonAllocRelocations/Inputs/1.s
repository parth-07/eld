.text
.globl _start
_start:
  ret

.section .debug_str,"MS",@progbits,1
.asciz "prefix-tail"
.asciz "tail"

.section .rodata.cst8,"aM",@progbits,8
.p2align 3
.xword 0x1122334455667788
.xword 0x1122334455667788

.section .debug_raw,"",@progbits
.xword _start + 3
.word .debug_str + 7
.word .debug_str + 13
.xword .rodata.cst8 + 11
.word huge + 9
.xword huge - 9

# Overlapping relocations must retain input snapshots and raw record order.
.Loverlap:
.xword 0xaabbccddeeff0011
.reloc .Loverlap, R_AARCH64_ABS64, huge
.reloc .Loverlap, R_AARCH64_ABS32, huge + 4

.section .debug_loc,"",@progbits
.xword dead + 7
.section .debug_ranges,"",@progbits
.xword dead + 7
.section .debug_info,"",@progbits
.xword dead + 7
.section .text.dead,"ax",@progbits
dead:
  ret
