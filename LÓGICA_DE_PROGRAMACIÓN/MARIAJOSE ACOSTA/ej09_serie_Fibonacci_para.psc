Algoritmo ej09_serie_Fibonacci_para
	// Declaracion de variables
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
		Escribir 'Ingrese el número de elementos en la serie:'
		Leer n
		Escribir n1
		Escribir n2
		// Desde i en 3 porque va a generar el 3er elemento de la serie
		Para i<-3 Hasta n Con Paso 1 Hacer
			suma <- n1+n2
			Escribir suma
			n1 <- n2
			n2 <- suma
		FinPara
		Escribir '¿Usted desea producir una nueva serie (S/N)?'
		Leer continuar
	FinMientras
	Escribir 'Fin de la Serie'
FinAlgoritmo
