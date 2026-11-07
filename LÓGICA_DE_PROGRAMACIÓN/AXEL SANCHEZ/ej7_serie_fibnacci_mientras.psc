Algoritmo ej7_serie_fibnacci_mientras
	// Declaracion de variables
	Definir Continuar Como Cadena
	Definir n1 Como Real
	Definir n2 Como Real
	Definir Suma Como Real
	Definir i Como Entero
	Definir n Como Entero
	
	// Inicializamos las variables
	Continuar <- 'S'
	Mientras Continuar=='S' O Continuar=='s' Hacer
		n1 <- 1
		n2 <- 1
		Suma <- 0
		Escribir 'Ingrese el numero de elementos en la serie:'
		Leer n
		
		Escribir n1
		Escribir n2
		i <- 2
		
		Mientras i < n Hacer
			Suma <- n1+n2
			Escribir Suma
			n1 <- n2
			n2 <- Suma
			i <- i+1
		FinMientras
		
		Escribir '¿Usted desea producir una nueva serie (S/N)?'
		Leer Continuar
	FinMientras
	Escribir 'Fin de la serie'
FinAlgoritmo