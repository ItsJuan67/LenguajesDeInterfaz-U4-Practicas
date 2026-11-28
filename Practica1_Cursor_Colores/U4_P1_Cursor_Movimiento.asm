INCLUDE Irvine32.inc

.data

	aviso        BYTE "Presione una tecla para avanzar. ", 0   ; mensaje de aviso
	textoInicial BYTE "ABCD", 0                                ; texto original
	remplazo     BYTE "XY", 0                                  ; texto que va encima de "CD"

.code

main PROC

	; Manipulacion de color de consola y texto
	mov  eax, yellow + (blue*16)        ; letra amarilla, fondo azul
	call SetTextColor                   ; aplica el color
	call Clrscr                         ; limpia la pantalla con ese color

	mov  edx, OFFSET aviso              ; EDX = direccion del aviso
	call WriteString                    ; muestra el aviso
	call ReadChar                       ; espera una tecla

	mov  dl, 4                          ; columna 4
	mov  dh, 2                          ; renglon 2
	call Gotoxy                         ; mueve el cursor ahi

	mov  edx, OFFSET textoInicial       ; EDX = direccion de "ABCD"
	call WriteString                    ; muestra "ABCD"
	call ReadChar                       ; espera una tecla

	mov  dl, 6                          ; columna 6 (donde esta la "C": 4 + 2)
	mov  dh, 2                          ; mismo renglon
	call Gotoxy                         ; mueve el cursor encima de "CD"

	mov  eax, black + (white*16)        ; letra negra, fondo blanco
	call SetTextColor                   ; aplica el nuevo color

	mov  edx, OFFSET remplazo           ; EDX = direccion de "XY"
	call WriteString                    ; escribe "XY" encima de "CD"
	call ReadChar                       ; espera una tecla

	mov  eax, lightGray + (black*16)    ; regresa al color normal de consola
	call SetTextColor

	exit                                ; fin del programa

main ENDP

END main
