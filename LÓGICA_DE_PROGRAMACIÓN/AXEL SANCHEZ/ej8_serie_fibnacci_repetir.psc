Algoritmo ej8_serie_fibnacci_repetir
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
			i <- 2
			Si n<=1 Entonces
				Escribir 'Error el valor debe ser mayor a dos'
			SiNo
				Repetir
					Suma <- n1+n2
					Escribir Suma
					n1 <- n2
					n2 <- Suma
					i <- i+1
				Hasta Que i==n
			FinSi
			
			Escribir '¿Usted desea producir una nueva serie (S/N)?'
			Leer Continuar
	FinMientras
	Escribir 'Fin de la serie'
FinAlgoritmo
