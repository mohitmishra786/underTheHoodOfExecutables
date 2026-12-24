# What Differs Between Distributions

The sizes, sections and headers in this book come from one machine. Build the same program on another distribution and some of them change, because each distribution packages its own version of the compiler, chooses the compiler's default options, and picks a C library.

These tables show what differs when the book's own samples are compiled with plain `gcc` on each distribution. All of them ran on x86-64. Properties that are equal everywhere are left out.

- Chapter 2 explains the ELF header, where the type is recorded, and chapter 3 the sections.
- Chapter 10 explains lazy binding.
- Chapter 12 explains what the interpreter, the dynamic loader, does at start.

## `hello.c` from chapter 1

| Property | ubuntu-24.04 | ubuntu-26.04 | debian-stable | fedora | alpine | opensuse-leap | rocky | arch |
|---|---|---|---|---|---|---|---|---|
| compiler | gcc 13.3.0 | gcc 15.2.0 | gcc 14.2.0 | gcc 16.2.1 | gcc 15.2.0 | gcc 15.3.0 | gcc 14.4.1 | gcc 16.2.1 |
| type | PIE | PIE | PIE | not PIE | PIE | not PIE | not PIE | PIE |
| c library | glibc | glibc | glibc | glibc | musl | glibc | glibc | glibc |
| interpreter | /lib64/ld-linux-x86-64.so.2 | /lib64/ld-linux-x86-64.so.2 | /lib64/ld-linux-x86-64.so.2 | /lib64/ld-linux-x86-64.so.2 | /lib/ld-musl-x86_64.so.1 | /lib64/ld-linux-x86-64.so.2 | /lib64/ld-linux-x86-64.so.2 | /lib64/ld-linux-x86-64.so.2 |
| libraries | libc.so.6 | libc.so.6 | libc.so.6 | libc.so.6 | libc.musl-x86_64.so.1 | libc.so.6 | libc.so.6 | libc.so.6 |
| glibc needed | 2.34 | 2.34 | 2.34 | 2.34 | none | 2.34 | 2.34 | 2.34 |
| relro | full | full | partial | partial | full | partial | partial | partial |
| binding | immediate | immediate | lazy | lazy | immediate | lazy | lazy | lazy |
| branch protection | IBT, SHSTK | IBT, SHSTK | none | none | none | none | none | none |
| size of .text | 263 | 263 | 259 | 267 | 351 | 267 | 251 | 275 |
| size of .rodata | 18 | 18 | 18 | 30 | 14 | 18 | 30 | 18 |
| size of .data | 16 | 16 | 16 | 4 | 8 | 16 | 4 | 16 |
| size of .bss | 8 | 8 | 8 | 4 | 80 | 8 | 4 | 8 |
| size of .eh_frame | 172 | 172 | 172 | 164 | 100 | 140 | 140 | 124 |

- **Compiler.** Each distribution packages its own version of the compiler.
- **Type.** GCC makes position independent executables (PIE) by default only when the distribution configures it with --enable-default-pie.
- **C library.** The C library brings its own dynamic loader, and some functions behave differently in musl and glibc.
- **Interpreter.** The C library and the architecture decide where the dynamic loader is. A program starts only where its loader exists at this path.
- **Libraries.** These are the names the linker recorded. The program starts only where all of them exist.
- **Glibc needed.** A program uses the newest version of each function that glibc had where it was built, and does not start with an older glibc.
- **Relro.** Full RELRO makes the table of function addresses read-only after start. It needs immediate binding.
- **Binding.** With immediate binding (-z now) the loader resolves every function at start. Some distributions make it the default.
- **Branch protection.** The linker marks a program for IBT and SHSTK (x86) or BTI and PAC (Arm) only when the compiler and the C library's startup files all support it.
- **Sizes.** Sizes follow from the compiler version, its default options and the startup files.

What the distributions say about their compiler's defaults: [ubuntu-24.04](https://documentation.ubuntu.com/security/security-features/process-memory/compiler-flags/), [ubuntu-26.04](https://documentation.ubuntu.com/security/security-features/process-memory/compiler-flags/), [debian-stable](https://wiki.debian.org/Hardening), [fedora](https://developers.redhat.com/blog/2018/03/21/compiler-and-linker-flags-gcc), [alpine](https://github.com/alpinelinux/aports/blob/master/main/gcc/APKBUILD), [opensuse-leap](https://software.opensuse.org/package/gcc-PIE), [arch](https://wiki.archlinux.org/title/Arch_package_guidelines/Security).

## `example.c` from chapter 2

| Property | ubuntu-24.04 | ubuntu-26.04 | debian-stable | fedora | alpine | opensuse-leap | rocky | arch |
|---|---|---|---|---|---|---|---|---|
| compiler | gcc 13.3.0 | gcc 15.2.0 | gcc 14.2.0 | gcc 16.2.1 | gcc 15.2.0 | gcc 15.3.0 | gcc 14.4.1 | gcc 16.2.1 |
| type | PIE | PIE | PIE | not PIE | PIE | not PIE | not PIE | PIE |
| c library | glibc | glibc | glibc | glibc | musl | glibc | glibc | glibc |
| interpreter | /lib64/ld-linux-x86-64.so.2 | /lib64/ld-linux-x86-64.so.2 | /lib64/ld-linux-x86-64.so.2 | /lib64/ld-linux-x86-64.so.2 | /lib/ld-musl-x86_64.so.1 | /lib64/ld-linux-x86-64.so.2 | /lib64/ld-linux-x86-64.so.2 | /lib64/ld-linux-x86-64.so.2 |
| libraries | libc.so.6 | libc.so.6 | libc.so.6 | libc.so.6 | libc.musl-x86_64.so.1 | libc.so.6 | libc.so.6 | libc.so.6 |
| glibc needed | 2.34 | 2.34 | 2.34 | 2.34 | none | 2.34 | 2.34 | 2.34 |
| relro | full | full | partial | partial | full | partial | partial | partial |
| binding | immediate | immediate | lazy | lazy | immediate | lazy | lazy | lazy |
| branch protection | IBT, SHSTK | IBT, SHSTK | none | none | none | none | none | none |
| size of .text | 296 | 291 | 288 | 291 | 375 | 291 | 280 | 299 |
| size of .rodata | 32 | 32 | 32 | 32 | 16 | 32 | 32 | 32 |
| size of .data | 20 | 20 | 20 | 8 | 12 | 20 | 8 | 20 |
| size of .bss | 12 | 12 | 12 | 8 | 88 | 12 | 8 | 12 |
| size of .eh_frame | 204 | 204 | 204 | 196 | 132 | 172 | 172 | 156 |

- **Compiler.** Each distribution packages its own version of the compiler.
- **Type.** GCC makes position independent executables (PIE) by default only when the distribution configures it with --enable-default-pie.
- **C library.** The C library brings its own dynamic loader, and some functions behave differently in musl and glibc.
- **Interpreter.** The C library and the architecture decide where the dynamic loader is. A program starts only where its loader exists at this path.
- **Libraries.** These are the names the linker recorded. The program starts only where all of them exist.
- **Glibc needed.** A program uses the newest version of each function that glibc had where it was built, and does not start with an older glibc.
- **Relro.** Full RELRO makes the table of function addresses read-only after start. It needs immediate binding.
- **Binding.** With immediate binding (-z now) the loader resolves every function at start. Some distributions make it the default.
- **Branch protection.** The linker marks a program for IBT and SHSTK (x86) or BTI and PAC (Arm) only when the compiler and the C library's startup files all support it.
- **Sizes.** Sizes follow from the compiler version, its default options and the startup files.

What the distributions say about their compiler's defaults: [ubuntu-24.04](https://documentation.ubuntu.com/security/security-features/process-memory/compiler-flags/), [ubuntu-26.04](https://documentation.ubuntu.com/security/security-features/process-memory/compiler-flags/), [debian-stable](https://wiki.debian.org/Hardening), [fedora](https://developers.redhat.com/blog/2018/03/21/compiler-and-linker-flags-gcc), [alpine](https://github.com/alpinelinux/aports/blob/master/main/gcc/APKBUILD), [opensuse-leap](https://software.opensuse.org/package/gcc-PIE), [arch](https://wiki.archlinux.org/title/Arch_package_guidelines/Security).

## Try it yourself

[DistroLab](https://github.com/mohitmishra786/distrolab) made these tables. With Docker or Podman running:

```bash
distrolab diff src/code/ch1/hello.c
```

`scripts/distribution-differences.sh` writes this page. A workflow runs it every month and opens a pull request when something has changed.
