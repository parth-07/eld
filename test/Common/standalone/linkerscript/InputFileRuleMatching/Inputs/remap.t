GROUP(foo.o)
SECTIONS {
  .wrong : { foo.o(.foo) }
  .matched : { bar.o(.foo) }
  .fallback : { *(.foo) }
}
