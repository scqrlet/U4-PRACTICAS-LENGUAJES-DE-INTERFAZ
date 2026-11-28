/* Materia: Lenguajes de Interfaz
Nombre: Lugo Martinez Jennifer Scarlet
Horario: 10:00-11:00 AM 
Docente: Dr. José Luis Medina Jiménez
Practica: PRACTICA 2 - PROGRAMACIÓN HIBRIDA
Descripcion: Programación hibrida entre C y ensamblador */ 

#include <stdio.h>

//Llamado del procedimiento de ensamblador

int _stdcall Sumar(int valor1, int valor2); //Indica al compilador que Sumar está definida en ensamblador

int main(void) {
	int valor1 = 40; //Asigna el primer valor
	int valor2 = 20; //Asigna el segundo valor

	int resultado = Sumar(valor1, valor2); // Llama a Sumar y recibe el resultado devuelto en EAX

	printf("Resultado: %d\n", resultado); // Imprime el resultado en consola
	return 0; 
}