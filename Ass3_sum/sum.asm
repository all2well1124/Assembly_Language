; SUM100.ASM  计算 1+2+...+100 并输出 5050（十进制）
.model small
.stack 100h

.data
; 这里也可以放提示字符串（本题不必须）
.code

main proc
    mov ax, @data
    mov ds, ax

    xor ax, ax          ; AX = sum = 0
    mov cx, 100         ; CX = 100

L1:
    add ax, cx          ; sum += CX (100+99+...+1)
    loop L1

    ; 现在 AX = 5050
    call PrintWordDec

    mov ah, 4Ch
    xor al, al
    int 21h
main endp

;---------------------------------------
; PrintWordDec: 以十进制输出 AX（无符号）
; 用栈保存每一位（满足“放栈中”的思想）
;---------------------------------------
PrintWordDec proc
    push ax
    push bx
    push cx
    push dx

    cmp ax, 0
    jne PWD_NZ
    mov dl, '0'
    mov ah, 02h
    int 21h
    jmp PWD_DONE

PWD_NZ:
    xor cx, cx          ; 统计位数
    mov bx, 10

PWD_DIV:
    xor dx, dx
    div bx              ; AX = AX/10, DX = 余数(0..9)
    push dx             ; 把余数压栈
    inc cx
    cmp ax, 0
    jne PWD_DIV

PWD_OUT:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop PWD_OUT

PWD_DONE:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
PrintWordDec endp

end main
