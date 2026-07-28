#  Install required tools

Install toolchain + emulator:

```bash
sudo pacman -S qemu aarch64-linux-gnu-binutils aarch64-linux-gnu-gcc gdb
sudo pacman -S arm-none-eabi-binutils arm-none-eabi-gcc
```


# ARM64 (AArch64) Assembly Setup, Build, and Debug Guide (Manjaro Linux)

This guide shows how to create, build, run, and debug a minimal **ARMv8-A (AArch64)** assembly program using **QEMU** and **GDB** on Manjaro Linux.


## 1. Build the binary

Assemble and link:

```bash
aarch64-linux-gnu-as hello_aarch64.s -o hello.o
aarch64-linux-gnu-ld hello.o -o hello
```

---

## 2. Run with QEMU

Run the binary normally:

```bash
qemu-aarch64 ./hello
```

Expected output:

```
Hello ARM64
```

---

## 3. Run with debugging enabled (QEMU)

Start QEMU in GDB server mode:

```bash
qemu-aarch64 -g 1234 ./hello
```

This pauses execution and waits for a debugger.

---

## 4. Debug with GDB (one-line attach + assembly view)

This is the **single-line command you requested**:

```bash
gdb -q ./hello -ex "target remote :1234" -ex "layout asm"
```

### What this command does

* `-q` → quiet startup
* `-ex "target remote :1234"` → connects to QEMU instantly
* `-ex "layout asm"` → opens assembly view immediately

---

# ARMV7E-M (Cortex M4)


## 1. Build the Binary

```bash
arm-none-eabi-as hello_m4.s -o hello.o
arm-none-eabi-as vectors.s -o vectors.o
arm-none-eabi-ld \
    -T link.ld \
    vectors.o hello.o \
    -o hello.elf
```

## 2. Execute with QEMU

```bash
qemu-system-arm \
    -M netduinoplus2 \
    -kernel hello.elf
```

Execution enters `Reset_Handler` and loops forever

## 3. Debug with QEMU
- In one terminal:
  ```bash
  qemu-system-arm \
    -M netduinoplus2 \
    -kernel hello.elf \
    -S -gdb tcp::1234
  ```
- In a second one:
```bash
gdb -q hello.elf \
    -ex "target remote :1234" \
    -ex "layout asm"
```


