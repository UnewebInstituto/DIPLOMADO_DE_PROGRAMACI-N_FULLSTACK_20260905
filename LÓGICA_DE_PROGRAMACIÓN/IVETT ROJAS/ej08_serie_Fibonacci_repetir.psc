Algoritmo ej08_serie_Fibonacci_repetir
	// Declaración de variables
	Definir continuar Como Cadena
	Definir n1 Como Real
	Definir n2 Como Real
	Definir suma Como Real
	Definir i Como Entero
	Definir n Como Entero
	// Inicialización de variables
	continuar <- 'S'
	Mientras continuar=='S' O continuar=='s' Hacer
		n1 <- 1
		n2 <- 1
		suma <- 0
		Escribir 'Ingrese el Número de elemento en la serie'
		Leer n
		i <- 2
		Si n<=i Entonces
			Escribir 'Error: El valor debe ser mayor a 2'
		SiNo
			Escribir n1
			Escribir n2
			Repetir
				suma <- n1+n2
				Escribir suma
				n1 <- n2
				n2 <- suma
				i <- i+1
			Hasta Que i==n
		FinSi
		Escribir 'Usted desea producir una nueva serie (S/N)'
		Leer continuar
	FinMientras
	Escribir 'Fin de la Serie'
FinAlgoritmo
