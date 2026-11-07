Algoritmo ej07_serie_Fibonacci_mientras
	// Declaración de variables
	definir continuar Como Caracter
	Definir n1 Como Real
	Definir n2 Como Real
	Definir suma Como Real
	Definir i Como Entero
	Definir n Como Entero
	// Inicialización de variables
	continuar <- "s"
	 Mientras continuar == "S" o continuar == "s" hacer 
	n1 <- 1
	n2 <- 1
	suma <- 0
	Escribir "Ingrese el número de elementos en la serie:"
	Leer n
	Escribir n1
	Escribir n2
	i <- 2 // Porque ya se tienen los 2 primeros de la serie
	Mientras i < n Hacer
		suma <- n1 + n2
		Escribir suma
		n1 <- n2
		n2 <- suma
		i <- i + 1
	FinMientras
	Escribir " ¿usted desea producir una nueva serie (S/N) ?"
	Leer continuar
FinMientras
escribir "fin de la serie" 

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	Escribir "Fin de la Serie"
FinAlgoritmo
