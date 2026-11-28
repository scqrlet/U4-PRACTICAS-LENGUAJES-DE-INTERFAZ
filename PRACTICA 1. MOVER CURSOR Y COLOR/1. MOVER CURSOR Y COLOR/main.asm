; Materia: Lenguajes de Interfaz
; Nombre: Lugo Martinez Jennifer Scarlet
; Horario: 10:00-11:00 AM 
; Docente: Dr. José Luis Medina Jiménez
; Practica: PRACTICA 2 - CALL y ESP
; Descripcion: Posicionamiento del cursor y cambio de colores en la consola.

INCLUDE Irvine32.inc

.data
aviso BYTE "Presione una tecla para continuar.", 0 ; Cadena de instrucción inicial
mensajeInicio BYTE "ABCD", 0 ; Cadena original que será sobrescrita parcialmente
reemplazo BYTE "XY", 0 ; Subcadena de reemplazo

.code
main PROC
    mov eax, green + (lightMagenta*16) ; Configura el texto a color verde con fondo magenta claro
    call setTextColor ; Aplica los atributos de color seleccionados
    call Clrscr ; Limpia la pantalla y aplica el color de fondo a toda la consola

    mov edx, OFFSET aviso ; Carga la dirección de memoria del mensaje inicial
    call WriteString ; Muestra el mensaje en pantalla
    call readChar ; Detiene la ejecución hasta que se presione una tecla

    mov dl,60 ; Asigna la coordenada horizontal
    mov dh,20 ; Asigna la coordenada vertical
    call Gotoxy ; Posiciona el cursor en las coordenadas (60, 20)

    mov edx, OFFSET mensajeInicio ; Carga la dirección de la cadena original
    call WriteString ; Imprime "ABCD" en la posición indicada
    call readChar ; Pausa la ejecución para observar el estado inicial

    mov dl,61 ; Desplaza la columna a 61 para ubicar el segundo carácter
    mov dh,20 ; Mantiene la fila 20
    call Gotoxy ; Mueve el cursor al punto donde se realizará el reemplazo
    call readChar ; Espera una tecla antes de modificar el formato y el texto

    mov eax, 5 + (yellow*16) ; Establece el color 5 (magenta) sobre fondo blanco
    call setTextColor ; Actualiza el color para las siguientes salidas

    mov edx, OFFSET reemplazo ; Carga la dirección de la cadena de reemplazo
    call WriteString ; Sobrescribe "XY" a partir de la posición actual del cursor

    mov dl,61 ; Establece la columna 61
    mov dh,21 ; Avanza a la siguiente fila (fila 21)
    call Gotoxy ; Reubica el cursor debajo del texto modificado

    call readChar ; Espera una tecla final antes de concluir la ejecución

    exit

main ENDP
END main