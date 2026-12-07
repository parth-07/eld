INPUT(1.o 2.o)
SECTIONS {
  .common : { 1.o(COMMON .scommon*) }
  .overridden : { 2.o(.text.bar) }
  .fallback : { *(.text.bar COMMON .scommon*) }
  .text : { *(.text*) }
}
