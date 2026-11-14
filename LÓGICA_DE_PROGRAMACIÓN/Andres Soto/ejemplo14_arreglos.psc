Algoritmo ejemplo14_arreglos
	// declaracion de variables
	Definir suma_edades Como Real
	Definir suma_estatura Como Real
	Definir promedio_edades Como Real
	Definir promedio_estatura Como Real
	Definir n Como Entero
	Definir j Como Entero
	Definir aux Como Entero
	// declaracion de arreglos
	Dimensionar alumnos(8)
	Dimensionar edades(8)
	Dimensionar estaturas(8)
	// inicializacion
	n <- 8
	suma_edades <- 0
	suma_estatura <- 0
	promedio_edades <- 0
	promedio_estatura <- 0
	// asignacion de valores en arreglos alumnos
	alumnos[0] <- 'maria'
	alumnos[1] <- 'axel'
	alumnos[2] <- 'jesus'
	alumnos[3] <- 'ana'
	alumnos[4] <- 'ivette'
	alumnos[5] <- 'misael'
	alumnos[6] <- 'william'
	alumnos[7] <- 'andres'
	// asignacion de valores en arreglos edades
	edades[0] <- 18
	edades[1] <- 20
	edades[2] <- 22
	edades[3] <- 19
	edades[4] <- 23
	edades[5] <- 24
	edades[6] <- 19
	edades[7] <- 25
	// asignacion de valores en arreglos estaturas
	estaturas[0] <- 1.61
	estaturas[1] <- 1.58
	estaturas[2] <- 1.70
	estaturas[3] <- 1.71
	estaturas[4] <- 1.67
	estaturas[5] <- 1.80
	estaturas[6] <- 1.69
	estaturas[7] <- 1.25
	// recorrido del arreglo alunmos
	Escribir 'Estudiantes Logica de Programacion'
	Escribir 'Nombre, Edad, Estatura '
	Definir i Como Entero
	Para i<-0 Hasta 7 Con Paso 1 Hacer
		Escribir alumnos[i], ',', edades[i], ' ,', estaturas[i]
		suma_edades <- suma_edades+edades[i]
		suma_estaturas <- suma_estaturas+estaturas[i]
	FinPara
	promedio_edades <- suma_edades/n
	Escribir 'promedio de edades:', promedio_edades
	promedio_estatura <- suma_estatura/n
	Escribir 'promedio de estatura:', promedio_estatura
	// ordenar las edades
	i <- 1
	Mientras i<n-1 Hacer
		j <- 0
		Mientras j<n-i Hacer
			Si edades[j]>edades[j+1] Entonces
				aux <- edades[j]
				edades[j] <- edades[j+1]
				edades[j+1]<-aux
			FinSi
			j <- j+1
		FinMientras
		i <- i+1
	FinMientras
	Escribir ' la mayor edad es:', edades[7]
	Escribir ' la menor edad es:', edades[0]
FinAlgoritmo
