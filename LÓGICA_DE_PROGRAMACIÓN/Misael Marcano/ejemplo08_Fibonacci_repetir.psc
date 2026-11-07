Algoritmo ejemplo08_Fibonacci_repetir
	// declaracion de variable
	Definir continuar Como Cadena
	Definir n1 Como Real
	Definir n2 Como Real
	Definir suma Como Real
	Definir i Como Entero
	Definir n Como Entero
	// inicializacion de variable
	continuar <- 's'
	Mientras continuar=='s' O continuar=='S' Hacer
		n1 <- 1
		n2 <- 1
		suma <- 0
		Escribir 'ingrese el numero de elementos en la serie'
		Leer n
		i <- 2
		Si n<=2 Entonces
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
		Escribir '¿Usted desea producir una nueva serie (S/N)?'
		Leer continuar
	FinMientras
	Escribir 'fin del ciclo repetir'
FinAlgoritmo
