Algoritmo ejemplo13_metodo_de_la_burbuja
	// definicion de variables
	Definir i Como Entero
	Definir j Como Entero
	Definir n Como Entero
	Definir aux Como Entero
	// definicion  de arreglos
	Dimensionar a(8)
	// inicializacion de variables
	i <- 1
	n <- 8
	// asignacion de valores del arreglo
	a[0] <- 6
	a[1] <- 5
	a[2] <- 3
	a[3] <- 1
	a[4] <- 8
	a[5] <- 7
	a[6] <- 2
	a[7] <- 4
	Escribir a[0], a[1], a[2], a[3], a[4], a[5], a[6], a[7]
	Mientras i<n-1 Hacer
		j <- 0
		Mientras j<n-i Hacer
			Si a[j]>a[j+1] Entonces
				aux <- a[j]
				a[j] <- a[j+1]
				a[j+1]<-aux
			FinSi
			Escribir a[0], a[1], a[2], a[3], a[4], a[5], a[6], a[7]
			j <- j+1
		FinMientras
		i <- i+1
	FinMientras
	Escribir a[0], a[1], a[2], a[3], a[4], a[5], a[6], a[7]
FinAlgoritmo
