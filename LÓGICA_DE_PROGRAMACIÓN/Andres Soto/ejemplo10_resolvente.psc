Algoritmo ejemplo10_resolvente
	// declaracion de variable
	Definir continuar Como Cadena
	Definir a Como Real
	Definir b Como Real
	Definir c Como Real
	Definir x1 Como Real
	Definir x2 Como Real
	Definir subradical Como Real
	// inicializacion de variables
	continuar <- 's'
	Mientras continuar=='S' O continuar=='s' Hacer
		Escribir 'ingrese valor de a'
		Leer a
		Si a==0 Entonces
			Escribir 'Error: a debe ser diferente a 0'
		SiNo
			Escribir 'Ingrese el valor de b'
			Leer b
			Escribir 'Ingrese el valor de c'
			Leer c
			subradical <- b*b-4*a*c
			Si subradical<0 Entonces
				Escribir 'Error: Expresion subradical debe ser <= 0'
			SiNo
				x1 <- (-b+raiz(subradical))/2*a
				x2 <- (-b-raiz(subradical))/2*a
				Escribir 'X1:', x1
				Escribir 'X2:', x2
			FinSi
		FinSi
		Escribir '¿Desea efectuar un nuevo calculo S/N?'
		Leer continuar
	FinMientras
	Escribir 'Fin del programa'
FinAlgoritmo
