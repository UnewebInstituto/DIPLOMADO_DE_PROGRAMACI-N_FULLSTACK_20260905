Algoritmo ejemplo09_serie_fibonacci_para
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
		Escribir n1
		Escribir n2
		// Desde i en 3 Porque va generar el 3er elemento de la serie
		Para i<-3 Hasta n Con Paso 1 Hacer
			suma <- n1+n2
			Escribir suma
			n1 <- n2
			n2 <- suma
		FinPara
		Escribir '¿Usted desea producir una nueva serie (S/N)?'
		Leer continuar
	FinMientras
	Escribir 'fin de la serie'
FinAlgoritmo
