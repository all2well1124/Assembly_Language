; CLOCKTSR.ASM  --  INT 1Ch TSR 时钟（右上角显示 HH:MM:SS）
; MASM 5.00 / DOSBox / .COM

.model tiny
.code
org 100h

start:
    jmp install

old1c   dd 0
lastsec db 0FFh
timestr db '00:00:00'
msg     db 'Clock TSR installed.$'

install:
    ; 取旧 INT 1Ch 向量：ES:BX
    mov ax,351Ch
    int 21h
    mov word ptr cs:[old1c], bx
    mov ax, es
    mov word ptr cs:[old1c+2], ax

    ; 设新 INT 1Ch 向量：DS:DX = new1c
    mov dx, offset new1c
    mov ax,251Ch
    int 21h

    ; 提示
    mov dx, offset msg
    mov ah,09h
    int 21h

    ; 常驻：DX=需要保留的段落数
    mov dx, offset end_res
    add dx, 0Fh
    mov cl, 4
    shr dx, cl
    mov ax,3100h
    int 21h

; -------------------------
; INT 1Ch handler
; -------------------------
new1c proc far
    ; MASM 5.00：必须一个一个 push
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push bp
    push ds
    push es

    ; 链到原来的 1Ch（模拟 INT：pushf + far call）
    pushf
    call dword ptr cs:[old1c]

    ; DS -> CS，访问本段变量
    push cs
    pop ds

    ; 取 RTC 时间：CH=小时(BCD) CL=分钟(BCD) DH=秒(BCD)
    mov ah,02h
    int 1Ah

    ; 秒没变就不刷新
    mov al, dh
    cmp al, lastsec
    je  short done
    mov lastsec, al

    ; timestr = HH:MM:SS
    mov al, ch
    call bcd2ascii
    mov timestr, ah
    mov timestr+1, al

    mov al, cl
    call bcd2ascii
    mov timestr+3, ah
    mov timestr+4, al

    mov al, dh
    call bcd2ascii
    mov timestr+6, ah
    mov timestr+7, al

    ; 写到右上角：B800:0000，第0行第72列
    mov ax,0B800h
    mov es,ax
    mov di,72*2
    lea si,timestr
    mov cx,8
    mov ah,07h
wloop:
    lodsb
    stosw
    loop wloop

done:
    ; 必须反向 pop
    pop es
    pop ds
    pop bp
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    iret
new1c endp

; AL=BCD -> AH,AL = ASCII 两位
bcd2ascii proc near
    push bx
    push cx

    mov bl, al
    and al, 0Fh
    add al, '0'

    mov bh, bl
    and bh, 0F0h
    mov cl, 4
    shr bh, cl
    add bh, '0'
    mov ah, bh

    pop cx
    pop bx
    ret
bcd2ascii endp

end_res label byte
end start
