Algoritmo ej13_metodo_de_la_burbuja
	Definir i, j, n, aux Como Entero 
	Dimensionar A[8]
	
	A[0] <- 6 
	A[1] <- 5
	A[2] <- 3
	A[3] <- 1
	A[4] <- 8
	A[5] <- 7
	A[6] <- 2
	A[7] <- 4
	
	n <- 8 
	
	Escribir "Arreglo sin ordenar:"
	Escribir A[0], " ", A[1], " ", A[2], " ", A[3], " ", A[4], " ", A[5], " ", A[6], " ", A[7]
	
	Para i <- 0 Hasta n - 2 Hacer
		Para j <- 0 Hasta n - 2 - i Hacer
			Si A[j] > A[j + 1] Entonces
				aux <- A[j]
				A[j] <- A[j + 1]
				A[j + 1] <- aux
			FinSi
		FinPara
	FinPara
	
	Escribir "Arreglo ordenado:"
	Escribir A[0], " ", A[1], " ", A[2], " ", A[3], " ", A[4], " ", A[5], " ", A[6], " ", A[7]
	
FinAlgoritmo