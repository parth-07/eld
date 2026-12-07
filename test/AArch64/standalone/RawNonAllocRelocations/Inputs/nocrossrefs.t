NOCROSSREFS(.debug_raw .text)
SECTIONS {
  .text 0x1000 : { *(.text) *(.text.dead) }
  .debug_raw 0 : { *(.debug_raw) }
}
