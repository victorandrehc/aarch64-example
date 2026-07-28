.global _start

.section .text
_start:
    mov x0, #1          // stdout (fd = 1)
    adr x1, message     // pointer to string
    mov x2, #13         // length
    mov x8, #64         // syscall: write
    svc #0

    mov x0, #0          // exit code
    mov x8, #93         // syscall: exit
    svc #0

.section .data
message:
    .ascii "Hello ARM64\n"
