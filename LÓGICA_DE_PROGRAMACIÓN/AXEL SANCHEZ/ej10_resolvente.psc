Algoritmo ej10_resolvente
	Definir continuar Como Cadena
	Definir a Como Real
	Definir b Como Real
	Definir c Como Real
	Definir x1 Como Real
	Definir x2 Como Real
	Definir subRadical Como Real
	continuar <- 'S'
	Mientras continuar=='S' O continuar=='s' Hacer
		Escribir 'Ingrese valor de A'
		Leer a
		Si a==0 Entonces
			Escribir 'Error el valor de A no puede ser 0'
		SiNo
			Escribir 'Ingrese valor de B'
			Leer b
			Escribir 'Ingrese valor de C'
			Leer c
			subRadical <- b*b-4*a*c
			Si subRadical<0 Entonces
				Escribir 'Error: El Sub Radical debe ser mayor o igual a 0'
			SiNo
				x1 <- (-b+Raiz(subRadical))/2*a
				x2 <- (-b+Raiz(subRadical))/2*a
				Escribir 'x1:', x1
				Escribir 'x2:', x2
			FinSi
		FinSi
		Escribir 'Desea efectuar un nuevo calculo(S/N):'
		Leer continuar
	FinMientras
	Escribir 'Fin del Programa'
FinAlgoritmo
