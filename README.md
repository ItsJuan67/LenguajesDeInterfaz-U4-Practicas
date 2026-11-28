# Lenguajes de Interfaz — Unidad 4: Prácticas

**Instituto Tecnológico de Culiacán (TecNM)** 
· Ingeniería en Sistemas Computacionales
**Materia:** Lenguajes de Interfaz 
· **Docente:** Dr. José Luis Medina Jiménez
**Alumno:** Juan Ramón Romero Adrián · **No. de control:** 23170321

Prácticas realizadas en clase durante la Unidad 4, escritas en ensamblador x86 (MASM/JWasm) con la biblioteca **Irvine32**.

## Estructura del repositorio

```
.
├── Practica1_Cursor_Colores/
│   └── U4_P1_Cursor_Movimiento.asm
├── Practica2_Programacion_Hibrida/
│   ├── U4_P2_Programacion hibrida.asm
│   └── main.c
└── Practica3_Unidades_Almacenamiento/
    └── U4_P3_ConeccionUSB.asm
```

## Práctica 1 — Posicionamiento del cursor y cambio de colores en consola

Archivo: `Practica1_Cursor_Colores/U4_P1_Cursor_Movimiento.asm`

- Cambia el color de la consola a letra amarilla sobre fondo azul con `SetTextColor` y limpia la pantalla con `Clrscr`.
- Usa `Gotoxy` para colocar el cursor en la columna 4, renglón 2, y escribe `ABCD`.
- Regresa el cursor a la columna 6 (encima de `CD`), cambia a letra negra sobre fondo blanco y sobrescribe con `XY`.
- Espera una tecla entre cada paso (`ReadChar`) y al final restaura el color normal de la consola.

## Práctica 2 — Programación híbrida entre C y ensamblador

Archivos: `Practica2_Programacion_Hibrida/U4_P2_Programacion hibrida.asm` y `main.c`

- El `.asm` define el procedimiento público `Sumar PROC primero:SDWORD, segundo:SDWORD`, que suma los dos parámetros y deja el resultado en `EAX`. No tiene `main`; solo exporta la función.
- `main.c` declara el prototipo `int _stdcall Sumar(int primero, int segundo);`, llama a la función en ensamblador con 20 y 13 e imprime `Resultado: 33`.
- Ambos lados usan la convención de llamada **stdcall** para que coincidan el paso de parámetros y la limpieza de la pila.

## Práctica 3 — Consulta de unidades de almacenamiento y detección de una nueva unidad

Archivo: `Practica3_Unidades_Almacenamiento/U4_P3_ConeccionUSB.asm`

- Llama a la API de Windows `GetLogicalDrives` (kernel32), que devuelve una máscara de bits donde el bit 0 es `A:`, el bit 1 es `B:`, etc.
- Recorre los bits de la `A` a la `Z` con `test`/`shr` e imprime cada unidad existente (`C:\`, `D:\`, …).
- El usuario conecta o retira una USB y presiona una tecla para volver a consultar, así se ve aparecer o desaparecer la nueva unidad. `ESC` termina el programa.
- Si la API devuelve 0, muestra un mensaje de error.

## Compilación

Ensamblado con JWasm y enlazado con JWlink contra `Irvine32.lib`, `Kernel32.lib` y `User32.lib` (formato Windows PE, 32 bits).
