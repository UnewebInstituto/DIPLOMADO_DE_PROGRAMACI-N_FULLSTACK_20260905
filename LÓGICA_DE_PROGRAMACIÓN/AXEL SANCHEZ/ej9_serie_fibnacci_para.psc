Algoritmo ej09_serie_fibnacci_para
	// Declariacion de variables
	
	Definir Continuar Como Cadena
	
	Definir n1 Como Real
	Definir n2 Como Real
	Definir Suma Como Real
	Definir i Como Entero
	Definir n Como Entero
	// Inicializamos las vaiables
	n1 <- 1
	n2 <- 1
	Suma <- 0
	
	Continuar <- 'S'
	Mientras Continuar=='S' O Continuar=='s' Hacer
		Escribir 'Escribir ingrese el numero de elementos en la serie:'
		Leer n
		Escribir n1
		Escribir n2
		Para i<-3 Hasta n Con Paso 1 Hacer
			Suma <- n1+n2
			Escribir Suma
			n1 <- n2
			n2 <- Suma
		FinPara
		Escribir '¿Usted desea producir una nueva serie (S/N)?'
		Leer Continuar
		
	FinMientras
	
	Escribir 'Fin de la serie'
FinAlgoritmo
