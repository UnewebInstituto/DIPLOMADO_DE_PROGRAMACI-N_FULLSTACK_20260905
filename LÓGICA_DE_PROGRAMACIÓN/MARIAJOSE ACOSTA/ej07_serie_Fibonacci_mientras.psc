Algoritmo ej07_serie_Fibonacci_mientras
	// Declaración de variables
	Definir continuar Como Caracter
	Definir n1 Como Real
	Definir n2 Como Real
	Definir suma Como Real
	Definir i Como Entero
	Definir n Como Entero
	// Inicialización de variables
	continuar <- "S"
	Mientras continuar == "S" O continuar == "s" Hacer
		n1 <- 1
		n2 <- 1
		suma <- 0
		Escribir 'Ingrese el número de elementos en la serie:'
		Leer n
		Escribir n1
		Escribir n2
		i <- 2
		Mientras i < n Hacer // Porque ya se tienen los 2 primeros de la serie
			suma <- n1 + n2
			Escribir suma
			n1 <- n2
			n2 <- suma
			i <- i + 1
		FinMientras
		Escribir "¿Usted desea producir una nueva serie (S/N)?"
		Leer continuar
    FinMientras
	Escribir 'Fin de la Serie'
FinAlgoritmo