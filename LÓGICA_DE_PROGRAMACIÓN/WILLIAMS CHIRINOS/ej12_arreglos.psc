Proceso ej12_arreglos
	// Declaracion de Variable
	Definir suma_edades Como Real
	Definir suma_estaturas Como Real
	Definir promedio_edades Como Real
	Definir promedio_estaturas Como Real
	Definir n Como Entero
	// Declaracion de Arreglos
	Dimensionar alumnos(8)
	Dimensionar edades(8) // 1era. Forma de Declaracion
	Dimensionar estaturas(8) // 2da.Forma de Declaracion
	// Incializacion de n
	n <- 8 // 3ra. Forma de Declaracion
	suma_edades <- 0
	suma_estaturas <- 0
	promedio_edades <- 0
	promedio_estaturas <- 0
	// Asignacion de valores en el arreglo de alumnos
	alumnos[0] <- 'Maria'
	alumnos[1] <- 'Axel'
	alumnos[2] <- 'Jesus'
	alumnos[3] <- 'Ana'
	alumnos[4] <- 'Ivette'
	alumnos[5] <- 'Misael'
	alumnos[6] <- 'William'
	alumnos[7] <- 'Andres'
	// Asignacion de valores en el arreglo de edades
	edades[0] <- 18
	edades[1] <- 20
	edades[2] <- 22
	edades[3] <- 19
	edades[4] <- 23
	edades[5] <- 24
	edades[6] <- 19
	edades[7] <- 25
	// Asignacion de valores en el arreglo de estaturas
	estaturas[0] <- 1.61
	estaturas[1] <- 1.58
	estaturas[2] <- 1.70
	estaturas[3] <- 1.71
	estaturas[4] <- 1.67
	estaturas[5] <- 1.80
	estaturas[6] <- 1.69
	estaturas[7] <- 1.72
	// Recorrido del arreglo alumnos
	Escribir 'Estudiantes Logica de Programcion'
	Definir i Como Entero
	Para i <- 0 Hasta 7 Con Paso 1 Hacer
		Escribir alumnos[i], ',', edades[i], ',', estaturas[i]
		suma_edades <- suma_edades+edades[i]
		suma_estaturas <- suma_estaturas+estaturas[i]
	FinPara
	promedio_edades <- suma_edades/n
	Escribir 'Promedio de edades:', promedio_edades
	promedio_estaturas <- suma_estaturas/n
	Escribir 'Promedio de estaturas:', promedio_estaturas
FinProceso
