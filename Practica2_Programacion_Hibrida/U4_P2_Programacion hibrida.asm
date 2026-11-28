INCLUDE Irvine32.inc

option casemap:none

.data
                                        ; no se necesitan variables

.code

Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD   ; funcion que recibe 2 numeros con signo
    mov eax, primero                    ; EAX = primer numero
    add eax, segundo                    ; EAX = EAX + segundo numero

    ret                                 ; regresa, el resultado queda en EAX

Sumar ENDP

END                                     ; sin main, este archivo solo tiene la funcion
