Algoritmo ejemplo10_resolvente
	// Declaraciones de variable
	Definir continuar Como Cadena
	Definir a Como Real
	Definir b Como Real
	Definir c Como Real
	Definir x1 Como Real
	Definir x2 Como Real
	Definir subRadical Como Real
	// inicializacion de variables
	continuar <- 's'
	Mientras continuar=='S' O continuar=='s' Hacer
		Escribir 'ingrese valor de a'
		Leer a
		Si a==0 Entonces
			Escribir 'Error: a debe sr diferente a 0'
		SiNo
			Escribir 'ingrese valor de b'
			Leer b
			Escribir 'ingrese el valor de c'
			Leer c
			subRadical <- b*b-4*a*c
			Si subRadical<0 Entonces
				Escribir 'Error: Expresion subradical debe ser >= 0'
			SiNo
				x1 <- (-b+Raiz(subRadical))/2*a
				x2 <- (-b-Raiz(subRadical))/2*a
				Escribir 'x1:', x1
				Escribir 'x2:', x2
			FinSi
		FinSi
		Escribir '¿Usted desea producir una nueva serie (S/N)?'
		Leer continuar
	FinMientras
	Escribir 'Fin del Programa'
FinAlgoritmo
