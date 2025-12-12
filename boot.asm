; boot.asm
BITS 16           ; Le decimos que es código de 16 bits (BIOS nativo)
ORG 0x7c00        ; La BIOS carga el USB en la dirección de memoria 0x7c00

start:
    ; Limpiar registros por seguridad
    xor ax, ax
    mov ds, ax
    mov es, ax

    ; Imprimir caracteres 
    mov ah, 0x0E  ; Función "Teletype output" (Escribir letra)
    
    ; Imprimir H
    mov al, 'H'
    int 0x10

    ; Imprimir O
    mov al, 'O'
    int 0x10

    ; Imprimir L
    mov al, 'L'
    int 0x10

    ; Imprimir A
    mov al, 'A'
    int 0x10

loop_infinito:
    jmp loop_infinito ; Detiene el procesador aquí para que no se reinicie


; La BIOS solo arranca si el archivo pesa 512 bytes exactos
; y termina con la firma 0xAA55.

times 510-($-$$) db 0 ; Rellena con ceros hasta el byte 510
dw 0xAA55             ; Los últimos 2 bytes (Firma de arranque)