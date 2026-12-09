# Notes

## Toolchain
- Ubuntu 24.04 (WSL2), package `gcc-aarch64-linux-gnu` 13.3.0 (`aarch64-linux-gnu-gcc`), with `binutils-aarch64-linux-gnu` and `libc6-dev-arm64-cross`.
- Prefix: `CROSS_COMPILE=aarch64-linux-gnu-`.

## Build command
    export CROSS_COMPILE=aarch64-linux-gnu-
    make clean && make

The Makefile builds `libmessage.so` from `message.c` with `-fPIC`, links `hello` from `main.o` against it with `-lmessage`, and writes the full commands to `build.log`.

## Runtime loader choice
`hello` is linked with `-Wl,-rpath,'$ORIGIN'`, which records `RUNPATH [$ORIGIN]`. At runtime the dynamic loader searches the directory containing `hello` for `libmessage.so`. No absolute host path is embedded, so `hello` and `libmessage.so` work when copied together to any directory. `libmessage.so` also has `SONAME libmessage.so`.

## Answers
- **Which option produces position-independent code, and why?** `-fPIC`. Shared-library code can be loaded at any address, and symbol references go through the GOT/PLT. Without it, the linker cannot make a shared object because its code would need text relocations, which prevent the pages being shared between processes.
- **Why does compiling on an x86_64 PC not mean the program runs there?** The compiler emits machine code for the target ISA (AArch64 here), and the ELF headers record the machine type. An x86_64 kernel cannot execute AArch64 instructions, and the dynamic loader and libc paths are also target-specific.

## Dynamic linkage (readelf)
- `NEEDED [libmessage.so]` in `hello` records the dependency on the library; `NEEDED [libc.so.6]` is the C library.
- `print_message` is `UND` in `hello` and `GLOBAL DEFAULT 11` (defined) in `libmessage.so`.
- `puts` is supplied by `libc.so.6` (`UND puts@GLIBC_2.17` in `libmessage.so`).

## Problems solved
- The Ubuntu WSL image had no AArch64 toolchain; it was installed with apt.
- The `file` command output was checked on its own because it was mixed with trace output in a combined run.
