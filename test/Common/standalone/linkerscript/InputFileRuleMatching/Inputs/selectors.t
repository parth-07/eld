SECTIONS {
  .basename : { foo.o(.sub) }
  .wrong : {
    search/foo.o(.foo) search/sub/foo.o(.sub)
    control.o(.control) libcontrol.a:*(.control)
    f*.o(.wild) libfoo.a:member.o(.archive)
  }
  .matched : {
    KEEP(foo.o(.foo))
    sub/foo.o(SORT_BY_NAME(.sub))
  }
  .wildcard : { search/*foo.o(.wild) }
  .archive : { search/libfoo.a:member.o(.archive) }
  .logical_exclusion : { *(EXCLUDE_FILE(foo.o libfoo.a:*) .excluded) }
  .resolved_exclusion : {
    *(EXCLUDE_FILE(search/foo.o search/libfoo.a:*) .physical_excluded)
  }
  .excluded : { *(.physical_excluded) }
  .control : { search/control.o(.control) search/libcontrol.a:*(.control) }
  .fallback : { *(.foo .sub .wild .archive .control) }
}
