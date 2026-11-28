#include <stdio.h>                      /* para usar printf */

/* llamado del procedimiento Sumar que esta en Sumar.asm */
int _stdcall Sumar(int primero, int segundo);   /* _stdcall igual que en el .asm */

int main(void) {
	int primero = 20;                   /* primer numero */
	int segundo = 13;                   /* segundo numero */

	int resultado = Sumar(primero, segundo);    /* llama a la funcion en ensamblador */

	printf("Resultado: %d", resultado); /* muestra el resultado (33) */

	return 0;                           /* fin del programa */
}

