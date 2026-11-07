Algoritmo ej10_resolvente
	Definir continuar Como Caracter
	Definir a Como Real
	Definir b Como Real
	Definir c Como Real
	Definir x1 Como Real
	Definir x2 Como Real
	Definir subRadical Como Real
	
	//Inicialización de variables
	continuar <-"S"
	Mientras continuar == "S" O continuar == "s" Hacer
		Escribir "Ingrese valor de a:"
		Leer a
		Si a == 0 Entonces
			Escribir "Error: a debe ser diferente de 0"
		SiNo
			Escribir  "Ingrese valor de b:"
			Leer b
			Escribir  "Ingrese valor de c:"
			Leer c
			subRadical <- b*b-4*a*c
			Si subRadical < 0 Entonces 
				Escribir "Error: Expresión sub radical"
				Escribir "Debe ser mayor o igual a 0."
			SiNo
				x1 <- (-b+Raiz(subRadical))/2*a
				x2 <- (-b-Raiz(subRadical))/2*a
				Escribir "x1:", x1
				Escribir "x2:", x2
			FinSi
		FinSi
		Escribir "Desea efectuar un nuevo calculo S/N"
		Leer continuar
	FinMientras
	Escribir "Fin del programa"
FinAlgoritmo
