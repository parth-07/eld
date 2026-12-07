.globl huge, large
.set huge, 0x100000001
.set large, 0x100000000
.section .debug_str,"MS",@progbits,1
.asciz "tail"
.section .rodata.cst8,"aM",@progbits,8
.p2align 3
.xword 0x1122334455667788
.section .debug_other,"MS",@progbits,1
.asciz "tail"
.section .debug_raw,"",@progbits
.word .debug_str + 2
.xword .rodata.cst8 + 3
.word .debug_other + 2
