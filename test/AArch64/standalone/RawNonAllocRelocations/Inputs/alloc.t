SECTIONS {
  .text 0x1000 : { *(.text) *(.text.dead) }
  .rodata 0x2000 : { *(.rodata.cst8) }
  .debug_str 0 : { *(.debug_str) }
  .data 0x3000 : { *(.data) *(.debug_raw) }
}
