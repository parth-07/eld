SECTIONS {
  .text 0x1000 : { *(.text) *(.text.dead) }
  .rodata 0x2000 : { *(.rodata.cst8) }
  .debug_str 0 : { *(.debug_str) }
  .debug_raw 0 : { *(.debug_raw) }
  .debug_loc 0 : { *(.debug_loc) }
  .debug_ranges 0 : { *(.debug_ranges) }
  .debug_info 0 : { *(.debug_info) }
}
