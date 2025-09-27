%include "io.inc"
section .data
    Ain equ 8A9h
    Aout equ 8AAh
    U0 equ 66h
    deltaU equ 0Ch
    Rc equ 11
    N equ 12
    t dw 11200
    dataArray times N dw 0
    USRRArray times N dw 0
section .bss
    isRcBitSet resb 1
section .text
    global main
main:
    mov ebp, esp; for correct debugging
    mov ax, 0
    mov ah, U0
    mov cx, N
    lea di, [USRRArray]
    lea si, [dataArray] 
    loop_of_rtos:
        ;in al, Ain
        mov ax, 0x800
        and ax, 0x900
        shr ax, Rc
        mov byte [isRcBitSet], al
        cmp byte [isRcBitSet], 1
        jne loop_of_rtos
        test cx, 1
        jnz odd_iteration
        jmp even_iteration
        rest:
            ;out Aout, ax
            mov di, ax
            PRINT_STRING "USRR_array: "
            PRINT_DEC 2, di
            add di, 2
            mov dx, cx
            call DELAY
            ;in ax, Ain
            mov si, ax
            PRINT_STRING " | data_array: "
            PRINT_DEC 2, si
            NEWLINE
            add si, 2
            add ah, deltaU
            mov cx, dx
            dec cx
            jnz loop_of_rtos
            jmp end_and_exit
    odd_iteration:
        mov al, 0
        or al, 0b10000000
        and al, 0b01011111
        jmp rest
    even_iteration:
        mov al, 0
        and al, 0b01111111
        or al, 0b10100000
        jmp rest
    DELAY:
        mov bx, [t]
        l1:
            mov cx, 885
            l2:
                nop
                nop
                nop
                nop
                nop
                nop
                loop l2
            dec bx
            jnz l1
            ret
    end_and_exit:
    ret