int foo __attribute__((section(".foo"))) = 1;
int excluded __attribute__((section(".excluded"))) = 2;
int wildcard __attribute__((section(".wild"))) = 7;
int physical_excluded __attribute__((section(".physical_excluded"))) = 8;
