Algoritmo ej13_ordenamiento_con_el_metodo_burbuja
	// definicion de varibles
	Definir i Como Entero
	Definir j Como Entero
	Definir n Como Entero
	Definir aux Como Entero
	// definicion de arreglo
	Dimensionar a(8)
	// inicializacion
	a[0] <- 6
	a[1] <- 5
	a[2] <- 3
	a[3] <- 1
	a[4] <- 8
	a[5] <- 7
	a[6] <- 2
	a[7] <- 4
	Escribir a[0], a[1], a[2], a[3], a[4], a[5], a[6], a[7]
	n <- 8 // tamaño de arrlego
	// proceso de ordenamiento
	i <- 1 
	Mientras i<n-1 Hacer
		j <- 0
		Mientras j<n-1 Hacer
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
