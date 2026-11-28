; Materia: Lenguajes de Interfaz
; Nombre: Lugo Martinez Jennifer Scarlet
; Horario: 10:00-11:00 AM 
; Docente: Dr. José Luis Medina Jiménez
; Practica: PRACTICA 3 - DETECCIÓN DE USB
; Descripcion: Consulta de unidades de almacenamiento activas en el sistema y detección de cambios al conectar o retirar una memoria USB.

INCLUDE Irvine32.inc 

GetLogicalDrives PROTO STDCALL ; Declara la API de Windows GetLogicalDrives

.data
titulo BYTE "UNIDADES DISPONIBLES", 0 ; Define el título principal
aviso BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0 ; Define el mensaje para actualizar
salida BYTE "PRESIONE ESC PARA TERMINAR", 0 ; Define el mensaje para salir

; Definimos la cadena como "A:\" para que WriteString imprima la letra seguida de ":\"
unidad BYTE "A:\", 0 ; Guarda la ruta de unidad actual de A a Z
mascara DWORD ? ; Almacena la máscara de unidades devuelta en EAX

msgError BYTE "Error al leer las unidades del sistema.", 0 ; Define el mensaje de error de lectura

.code
main PROC
Actualizar:
    call Clrscr ; Limpia toda la pantalla de la consola

    mov edx, OFFSET titulo ; Carga la dirección del título en EDX
    call WriteString ; Imprime el título en pantalla
    call Crlf ; Realiza un salto de línea
    call Crlf ; Realiza otro salto de línea para separar

    INVOKE GetLogicalDrives ; Consulta las unidades activas del sistema
    cmp eax, 0 ; Verifica si EAX es igual a cero
    je ErrorLectura ; Salta a ErrorLectura si falló la consulta

    mov mascara, eax ; Guarda la máscara de bits en memoria
    mov unidad, 'A' ; Reinicia la letra inicial a 'A'

Revisar:
    ; Verificar si el bit menos significativo de la máscara está activo (1 = unidad existe)
    test mascara, 1 ; Comprueba si el bit 0 está en 1
    jz Siguiente ; Salta a Siguiente si la unidad no existe

    ; Mostrar la unidad actual (ej. "A:\")
    mov edx, OFFSET unidad ; Carga la cadena de la unidad actual
    call WriteString ; Imprime la unidad en pantalla
    call Crlf ; Realiza un salto de línea

Siguiente:
    shr mascara, 1 ; Desplaza la máscara un bit a la derecha
    inc unidad ; Avanza a la siguiente letra de unidad

    cmp unidad, 'Z' ; Compara la letra actual con 'Z'
    jbe Revisar ; Repite el ciclo si aún no pasa de 'Z'

    call Crlf ; Realiza un salto de línea antes de los avisos
    mov edx, OFFSET aviso ; Carga el mensaje de actualización
    call WriteString ; Imprime el aviso en pantalla
    call Crlf ; Realiza un salto de línea
    mov edx, OFFSET salida ; Carga el mensaje de salida
    call WriteString ; Imprime el mensaje de salida
    call Crlf ; Realiza un salto de línea

Esperar:
    ; Esperar que se presione una tecla 
    call readChar ; Lee una tecla y guarda su código en AL

    ; Comprobar si la tecla presionada es ESC 
    cmp al, 27 ; Compara la tecla leída con el código 27 (ESC)
    je Salir ; Salta a Salir si se presionó ESC

    ; Si es cualquier otra tecla diferente a ESC, volvemos a actualizar
    jmp Actualizar ; Regresa a Actualizar para refrescar las unidades

ErrorLectura:
    mov edx, OFFSET msgError ; Carga el mensaje de error en EDX
    call WriteString ; Imprime el mensaje de error en pantalla
    call Crlf ; Realiza un salto de línea

Salir:
    exit

main ENDP
END main