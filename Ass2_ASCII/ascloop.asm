; ascii_loop.asm  打印 a-z，每行 13 个字母（用 loop）
.model small
.stack 100h

.code
main proc
    mov ax, @data
    mov ds, ax

    mov bl, 'a'        ; 当前要输出的字母放 BL
    mov cx, 2          ; 外层循环：2 行

outer_loop:
    push cx            ; 关键：保存外层 CX（因为内层也要用 CX）

    mov cx, 13         ; 内层循环：每行 13 个字母

inner_loop:
    ; 输出字母：AH=02h, DL=字符
    mov dl, bl
    mov ah, 02h
    int 21h

    ; 不是本行最后一个字母就输出空格
    cmp cx, 1
    je  no_space
    mov dl, ' '
    mov ah, 02h
    int 21h
no_space:

    inc bl             ; 下一个字母
    loop inner_loop    ; CX--，若 CX!=0 继续

    ; 换行：CR LF
    mov dl, 0Dh
    mov ah, 02h
    int 21h
    mov dl, 0Ah
    mov ah, 02h
    int 21h

    pop cx             ; 恢复外层 CX
    loop outer_loop    ; 外层循环 2 次

    ; 退出程序
    mov ax, 4C00h
    int 21h
main endp
end main
