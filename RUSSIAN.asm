.model small
.stack 100h

.data


; ========= GAME VARS =========

seed         dw 0
tmpLine      db 260 dup(0)

.code

; =========================
; BIOS UTILS
; =========================
ClearScreen proc
    mov ax, 0003h
    int 10h
    ret
ClearScreen endp

GotoXY proc
    mov ah, 02h
    mov bh, 0
    int 10h
    ret
GotoXY endp

PrintZ proc
PZ_L1:
    lodsb
    cmp al, 0
    je PZ_Done
    mov ah, 0Eh
    mov bh, 0
    int 10h
    jmp PZ_L1
PZ_Done:
    ret
PrintZ endp

PrintZAt proc
    call GotoXY
    call PrintZ
    ret
PrintZAt endp

DelaySmall proc
    push cx
    push dx
    mov cx, 650
DS1:
    mov dx, 200
DS2:
    dec dx
    jnz DS2
    loop DS1
    pop dx
    pop cx
    ret
DelaySmall endp

; BIG delay for PC auto-shoot
DelayBig proc
    push cx
    mov cx, 18
DB_L:
    call DelaySmall
    loop DB_L
    pop cx
    ret
DelayBig endp

; Medium delay (used for spinning chamber)
DelayMed proc
    push cx
    mov cx, 8
DM_L:
    call DelaySmall
    loop DM_L
    pop cx
    ret
DelayMed endp

ClearLineAt proc
    push ax
    call GotoXY
    mov al, ' '
CL1:
    mov ah, 0Eh
    mov bh, 0
    int 10h
    loop CL1
    pop ax
    ret
ClearLineAt endp

; =========================
; RNG
; =========================
MixSeed proc
    push ax
    push bx
    push cx
    push dx

    mov ah, 00h
    int 1Ah
    mov ax, dx
    xor ax, cx

    in  al, 40h
    mov ah, al
    in  al, 40h
    xor ah, al

    mov bx, seed
    xor bx, ax
    rol bx, 1
    add bx, 0B400h
    mov seed, bx

    pop dx
    pop cx
    pop bx
    pop ax
    ret
MixSeed endp

WaitKey proc
    mov ah, 00h
    int 16h
    push ax
    call MixSeed
    pop ax
    push bx
    mov bx, seed
    xor bx, ax
    rol bx, 1
    mov seed, bx
    pop bx
    ret
WaitKey endp

InitRand proc
    call MixSeed
    call MixSeed
    call MixSeed
    ret
InitRand endp

Rand16 proc
    push bx
    push dx
    mov ax, seed
    mov bx, 25173
    mul bx
    add ax, 13849
    mov seed, ax
    pop dx
    pop bx
    ret
Rand16 endp

Rand1toN proc               ; BL=N, out AL=1..N
    push bx
    push dx
    xor bh, bh
    call Rand16
    xor dx, dx
    div bx
    mov al, dl
    inc al
    pop dx
    pop bx
    ret
Rand1toN endp
; =========================
; MAIN
; =========================
main proc
    mov ax, @data
    mov ds, ax

    call InitRand
    mov ah, 4Ch
    int 21h

main endp

end main
