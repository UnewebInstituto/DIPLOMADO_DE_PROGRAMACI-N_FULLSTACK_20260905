Algoritmo ejemplo13_metodo_de_la_burbuja
	// definicion de variables
	Definir i Como Entero
	Definir j Como Entero
	Definir n Como Entero
	Definir aux Como Entero
	// definicion de arreglo
	Dimensionar A(8)
	// inicializacion de variables
	A[0] <- 6
	A[1] <- 5
	A[2] <- 3
	A[3] <- 1
	A[4] <- 8
	A[5] <- 7
	A[6] <- 2
	A[7] <- 4
	Escribir A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7]
	n <- 8
	// proceso de ordenamiento
	i <- 1 // tamaño del arreglo
	Mientras i<n-1 Hacer
		j <- 0
		Mientras j<n-i Hacer
			Si A[j]>A[j+1] Entonces
				aux <- A[j]
				A[j] <- A[j+1]
				A[j+1]<-aux
			FinSi
			Escribir A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7]
			j <- j+1
		FinMientras
		i <- i+1
	FinMientras
	Escribir A[0], A[1], A[2], A[3], A[4], A[5], A[6], A[7]
FinAlgoritmo
