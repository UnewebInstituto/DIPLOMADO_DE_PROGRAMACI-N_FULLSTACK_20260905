Algoritmo ejemplo07_serie_fibonacci_mientras
	// declaracion de variables
	Definir n1 Como Real
	Definir n2 Como Real
	Definir suma Como Real
	Definir i Como Entero
	Definir n Como Entero
	// inicializacion de variables
	continuar <- 's'
	Mientras continuar=='s' O continuar=='s' Hacer
		n1 <- 1
		n2 <- 1
		suma <- 0
		Escribir 'ingrese el numero de elemento en la serie:'
		Leer n
		Escribir n1
		Escribir n2
		i <- 2
		Mientras i<n Hacer
			suma <- n1+n2 // porque ya se tiene los 2 primeros de la serie
			Escribir suma
			n1 <- n2
			n2 <- suma
			i <- i+1
		FinMientras
		Escribir '¿usted desea producir una nueva serie (S/N)?'
		Leer continuar
	FinMientras
	Escribir 'fin de la serie'
FinAlgoritmo
