INPUT(foo.o sub/foo.o)
SECTIONS {
  .matched : { foo.o(.foo) sub/foo.o(.sub) }
  .fallback : { *(.foo .sub) }
}
