INCLUDE Irvine32.inc
INCLUDELIB kernel32.lib

GetLogicalDrives PROTO STDCALL          ; API de Windows: devuelve un bitmask de unidades

.data
titulo      BYTE "UNIDADES DISPONIBLES", 0
aviso       BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0
salida      BYTE "PRESIONE ESC PARA TERMINAR", 0
msgError    BYTE "ERROR: NO SE PUDIERON LEER LAS UNIDADES", 0
unidad      BYTE "A:\", 0
mascara     DWORD ?

.code
main PROC

Actualizar:
    call Clrscr
    mov  edx, OFFSET titulo
    call WriteString
    call Crlf
    call Crlf

    INVOKE GetLogicalDrives             ; EAX = bitmask (bit 0 = A:, bit 1 = B:, ...)
    cmp  eax, 0
    je   ErrorLectura

    mov  mascara, eax
    mov  unidad, 'A'                    ; empezar desde la letra A

Revisar:
    test mascara, 1                     ; ¿existe la unidad actual?
    jz   Siguiente                      ; si no existe, pasar a la siguiente

    mov  edx, OFFSET unidad             ; imprimir "X:\"
    call WriteString
    call Crlf

Siguiente:
    shr  mascara, 1                     ; mover el siguiente bit a la posición 0
    inc  unidad                         ; siguiente letra
    cmp  unidad, 'Z'
    jbe  Revisar

Esperar:
    call Crlf
    mov  edx, OFFSET aviso
    call WriteString
    call Crlf
    mov  edx, OFFSET salida
    call WriteString
    call Crlf

    call ReadChar                       ; AL = tecla presionada
    cmp  al, 1Bh                        ; 1Bh = ESC
    je   Fin
    jmp  Actualizar                     ; cualquier otra tecla vuelve a revisar las unidades

ErrorLectura:
    mov  edx, OFFSET msgError
    call WriteString
    call Crlf
    call WaitMsg

Fin:
    exit

main ENDP
END main
