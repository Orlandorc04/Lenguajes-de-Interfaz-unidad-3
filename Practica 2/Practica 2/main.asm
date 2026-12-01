MATERIA: LENGUAJES DE INTERFAZ
ALUMNO: RAMIREZ CASTRO JOSE ORLANDO
HORARIO: 9-10
DOCENTE: DR.JOSE LUIS MEDINA JIMENEZ

INCLUDE Irvine32.inc

.data

.code
main PROC 
	; Lee la cima del stack
	mov eax,[esp]
	call WriteHEx
	call Crlf
	call procUno ; Hace una llamada al procedimiento procUno	
	exit
main ENDP
	
procUno PROC
	; Lee la cima del stack que contiene la dirección de retorno de procUno
	mov eax, [esp]
	call WriteHex
	call Crlf
	; Al invocar procDos, se empuja una nueva dirección de retorno al stack
	call procDos
	
	ret
procUno ENDP

procDos PROC
	; Lee la cima del stack que contiene la dirección de retorno de procDos
	mov eax, [esp]
	call WriteHex
	call Crlf
	ret
procDos ENDP

END main