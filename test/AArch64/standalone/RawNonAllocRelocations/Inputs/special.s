.text
.globl resolver
.type resolver, @gnu_indirect_function
resolver:
  ret
.section .tdata,"awT",@progbits
.globl tls
.type tls, @tls_object
tls:
  .xword 0
.section .debug_tls,"",@progbits
.xword tls + 2
.section .debug_ifunc,"",@progbits
.xword resolver + 4
