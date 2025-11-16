# Hello World Example

A simple Hello World C program designed for cross-compilation to Raspberry Pi 4, suitable for use as a Buildroot package.

## Building

### Direct Cross-Compilation

For 64-bit Raspberry Pi 4:
```bash
make CROSS_COMPILE=aarch64-linux-gnu-
```

For 32-bit Raspberry Pi 4:
```bash
make CROSS_COMPILE=arm-linux-gnueabihf-
```

### As a Buildroot Package

1. Copy this directory to `package/helloworld-example/` in your Buildroot tree
2. Add `source "package/helloworld-example/Config.in"` to `package/Config.in`
3. Run `make menuconfig` and enable `helloworld-example`
4. Build with `make`

## Files

- `hello.c` - The main Hello World program
- `Makefile` - Cross-compilation Makefile
- `Config.in` - Buildroot package configuration
- `helloworld-example.mk` - Buildroot package makefile

