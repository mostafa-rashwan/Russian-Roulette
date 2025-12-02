.model small
.stack 100h

.data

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
; MAIN
; =========================
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 4Ch
    int 21h

main endp

end main
