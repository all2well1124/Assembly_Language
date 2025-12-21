; ascii_jmp.asm  打印 a-z，每行 13 个字母（用条件跳转，不用 loop）
.model small
.stack 100h

.code
main proc
    mov ax, @data
    mov ds, ax

    mov bl, 'a'      ; 当前字母
    mov dh, 2        ; 外层计数：2 行（用 DH 当计数器）

outer_jmp:
    mov cl, 13       ; 内层计数：13 个字母（用 CL）

inner_jmp:
    ; 打印字母
    mov dl, bl
    mov ah, 02h
    int 21h

    ; 如果不是本行最后一个，打印空格
    cmp cl, 1
    je  no_space2
    mov dl, ' '
    mov ah, 02h
    int 21h
no_space2:

    inc bl           ; 下一个字母

    dec cl
    jnz inner_jmp    ; CL != 0 继续内层

    ; 换行
    mov dl, 0Dh
    mov ah, 02h
    int 21h
    mov dl, 0Ah
    mov ah, 02h
    int 21h

    dec dh
    jnz outer_jmp    ; DH != 0 继续外层

    mov ax, 4C00h
    int 21h
main endp
end main
