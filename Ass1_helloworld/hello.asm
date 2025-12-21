; hello.asm  (MASM 16-bit EXE)
.model small
.stack 100h

.data
msg db 'Hello, world!', 0Dh, 0Ah, '$'   ; 0D0A=换行回车，$ 结尾给 AH=09h 用

.code
main proc
    mov ax, @data
    mov ds, ax

    mov dx, offset msg
    mov ah, 09h
    int 21h

    mov ax, 4C00h
    int 21h
main endp
end main
