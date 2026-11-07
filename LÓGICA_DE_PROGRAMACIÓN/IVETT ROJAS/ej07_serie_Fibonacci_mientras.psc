Algoritmo ej07_serie_Fibonacci_mientras
	// Declaración de variables
	Definir n1 Como Real
	Definir n2 Como Real
	Definir suma Como Real
	Definir i Como Entero
	// Inicialización de variables
	n1 <- 1
	n2 <- 1
	suma <- 0
	Escribir 'Ingrese el Número de elemnto en la serie'
	Leer n
	Escribir n1
	Escribir n2
	i <- 2
	// Inciar el ciclo
	Mientras i<n Hacer
		suma <- n1+n2
		Escribir suma
		n1 <- n2
		n2 <- suma
		i <- i+1
	FinMientras
	Escribir 'Fin de la Serie'
FinAlgoritmo
