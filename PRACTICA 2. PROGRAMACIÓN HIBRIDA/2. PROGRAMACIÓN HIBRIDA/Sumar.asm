; Materia: Lenguajes de Interfaz
; Nombre: Lugo Martinez Jennifer Scarlet
; Horario: 10:00-11:00 AM 
; Docente: Dr. José Luis Medina Jiménez
; Practica: PRACTICA 2 - PROGRAMACIÓN HIBRIDA
; Descripcion: Programación hibrida entre C y ensamblador */ 

INCLUDE Irvine32.inc 

.data
option casemap:none ; Indica al ensamblador que respete mayúsculas y minúsculas en los nombres de símbolos

.code
Sumar PROC PUBLIC valor1:SDWORD, valor2:SDWORD ; Función pública que recibe dos enteros de 32 bits con signo desde C
	mov eax, valor1 ; Carga el primer operando en EAX 
	add eax, valor2 ; Suma el segundo operando al valor acumulado en EAX

	ret ; Regresa al llamador en C conservando el resultado en EAX

Sumar ENDP
END 