Escribir '¿Usted desea producir una nueva serie (S/N)?'
Leer continuar
FinMientrasAlgoritmo Ejemplo07_serie_fibonacci_mientras
	// declaracion de variable
	Definir continuar Como Cadena
	Definir n1 Como Real
	Definir n2 Como Real
	Definir suma Como Real
	Definir i Como Entero
	Definir n Como Entero
	// inicializaion de variables
	continuar <- 's'
	Mientras continuar=='s' O continuar=='S' Hacer
		n1 <- 1
		n2 <- 1
		suma <- 0
		Escribir 'Ingrese el numero de elementos en la serie'
		Leer n
		Escribir n1
		Escribir n2
		i <- 2
		Mientras i<n Hacer
			suma <- n1+n2
			Escribir suma // Porqque ya se tiene los 2 primeros valores de la serie
			n1 <- n2
			n2 <- suma
			i <- i+1
		FinMientras
		Escribir '¿Usted desea producir una nueva serie (S/N)?'
		Leer continuar
	FinMientras
	Escribir 'fin de la serie'
FinAlgoritmo
