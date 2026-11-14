Algoritmo ej14_arreglos
	// declaracion de variables
	Definir suma_edades Como Real
	Definir suma_estatura Como Real
	Definir promedio_edades Como Real
	Definir promedio_estaturas Como Real
	Definir n Como Entero
	Definir j Como Entero
	Definir aux Como Entero
	// delcaracion de arreglos
	Dimensionar alumnos(8)
	Dimensionar edades(8)
	Dimensionar estatura(8)
	// incializacion
	n <- 8
	suma_edades <- 0
	suma_estatura <- 0
	promedio_edades <- 0
	promedio_estaturas <- 0
	// asignacion de valores en el arreglos edades
	alumnos[0] <- 'maria'
	alumnos[1] <- 'axel'
	alumnos[2] <- 'jesus'
	alumnos[3] <- 'ana'
	alumnos[4] <- 'misael'
	alumnos[5] <- 'willian'
	alumnos[6] <- 'ivette'
	alumnos[7] <- 'andrés'
	// asignacion de valores en el arreglo alumnos
	edades[0] <- 18
	edades[1] <- 20
	edades[2] <- 22
	edades[3] <- 19
	edades[4] <- 23
	edades[5] <- 24
	edades[6] <- 19
	edades[7] <- 25
	// asignacion de valores en el arreglo de estaturas alumnos
	estatura[0] <- 1.61
	estatura[1] <- 1.58
	estatura[2] <- 1.76
	estatura[3] <- 1.70
	estatura[4] <- 1.67
	estatura[5] <- 1.80
	estatura[6] <- 1.69
	estatura[7] <- 1.72
	// recorrido del arreglo alumnos
	Escribir 'estudiantes de logica de programacion'
	Para i<-0 Hasta 7 Con Paso 1 Hacer
		Escribir alumnos[i], ',', edades[i], ',', estatura[i]
		suma_edades <- suma_edades+edades[i]
		suma_estatura <- suma_estatura+estatura[i]
	FinPara
	promedio_edades <- suma_edades/n
	Escribir 'promedio_edades:', promedio_edades
	promedio_estaturas <- suma_estatura/n
	Escribir 'promedio_estaturas:', promedio_estaturas
	// ordenar las edades
	i <- 1
	Mientras i<n-1 Hacer
		j <- 0
		Mientras j<n-1 Hacer
			Si edades[j]>edades[j+1] Entonces
				aux <- edades[j]
				edades[j] <- edades[j+1]
				edades[j+1]<-aux
			FinSi
			j <- j+1
		FinMientras
		i <- i+1
	FinMientras
	Escribir 'la mayor edad es: ', edades[7]
	Escribir 'la menor edad es:', edades[0]
FinAlgoritmo
