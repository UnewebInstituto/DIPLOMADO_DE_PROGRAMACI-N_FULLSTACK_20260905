Algoritmo ej10_resolvente
	// Delcaracion de varibles
	Definir continuar Como Cadena
	Definir a Como Real
	Definir b Como Real
	Definir c Como Real
	Definir x1 Como Real
	Definir x2 Como Real
	Definir subRadical Como Real
	// Inicializacion de varibles
	continuar <- 'S'
	Mientras continuar=='s' O continuar=='S' Hacer
		Escribir 'ingrese valor de a:'
		Leer a
		Si a==0 Entonces
			Escribir 'ERROR: a debe ser diferente de 0'
		SiNo
			Escribir 'ingrese valor de b:'
			Leer b
			Escribir 'ingrese valor de c:'
			Leer c
			subRadical <- b*b-4*a*c
			Si subRadical<0 Entonces
				Escribir 'ERROR: exprecion sub radical debe ser >0'
				Escribir 'debe ser mayor o igual a 0'
			SiNo
				x1 <- (-b+Raiz(subRadical))/2*a
				x2 <- (-b-Raiz(subRadical))/2*a
				Escribir 'x1:', x1
				Escribir 'x2:', x2
			FinSi
		FinSi
		Escribir '¿Desea efectuar un nuevo calculo S/N?'
		Leer continuar
	FinMientras
	Escribir 'fin del programa'
FinAlgoritmo
