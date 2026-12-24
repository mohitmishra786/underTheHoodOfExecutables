#!/bin/sh
# Writes the page about the differences between distributions from the book's
# own sample programs. It needs Docker and distrolab:
#
#   go install github.com/mohitmishra786/distrolab/cmd/distrolab@latest
#   scripts/distribution-differences.sh
set -eu
cd "$(dirname "$0")/.."
dir=src/Appendix-Distribution-Differences
page=$dir/What-Differs-Between-Distributions.md
mkdir -p "$dir"
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT

table() {
    # Only the directory of the sample is copied into the containers.
    distrolab diff --project "$(dirname "$1")" --format markdown "$1"
}

{
    cat <<'TEXT'
# What Differs Between Distributions

The sizes, sections and headers in this book come from one machine. Build the same program on another distribution and some of them change, because each distribution packages its own version of the compiler, chooses the compiler's default options, and picks a C library.

These tables show what differs when the book's own samples are compiled with plain `gcc` on each distribution. All of them ran on x86-64. Properties that are equal everywhere are left out.

- Chapter 2 explains the ELF header, where the type is recorded, and chapter 3 the sections.
- Chapter 10 explains lazy binding.
- Chapter 12 explains what the interpreter, the dynamic loader, does at start.

## `hello.c` from chapter 1

TEXT
    table src/code/ch1/hello.c
    cat <<'TEXT'

## `example.c` from chapter 2

TEXT
    table src/code/ch2/example.c
    cat <<'TEXT'

## Try it yourself

[DistroLab](https://github.com/mohitmishra786/distrolab) made these tables. With Docker or Podman running:

```bash
distrolab diff src/code/ch1/hello.c
```

`scripts/distribution-differences.sh` writes this page. A workflow runs it every month and opens a pull request when something has changed.
TEXT
} >"$tmp"
cat "$tmp" >"$page"
