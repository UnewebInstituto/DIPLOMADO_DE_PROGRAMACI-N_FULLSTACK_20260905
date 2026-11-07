Algoritmo ej09_serie_fibonachi_para
	// declaracion de vairable
	Definir continuar Como Cadena
	Definir n1 Como Real
	Definir n2 Como Real
	Definir suma Como Real
	Definir i Como Entero
	Definir n Como Entero
	// inicializacion de varibles
	continuar <- 's'
	Mientras continuar=='S' O continuar=='s' Hacer
		n1 <- 1
		n2 <- 2
		suma <- 0
		Escribir 'numero de elementos en la serie'
		Leer n
		Escribir n1
		Escribir n2
		// desde i igual en 3 porque va a general el 3er elemento de la serie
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
