Algoritmo ej07_serie_Fibonacci_mientras
	// Declaración de variables
	definir continuar como caracter 
	Definir n1 Como Real
	Definir n2 Como Real
	Definir suma Como Real
	Definir i Como Entero
	Definir n Como Entero
	// Inicialización de variables
	continuar <- "s"
	Mientras  continuar == "S" O continuar == "s" hacer 
		
			n1 <- 1
		n2 <- 1
		suma <- 0
		Escribir "Ingrese el número de elementos en la serie:"
		Leer n
		Escribir n1
		Escribir n2
		// desde i en 3 porque va a generar el 3er elemento de la serie 
		para i <- 3 hasta n con paso 1 hacer 
			suma <- n1 + n2
			Escribir suma
			n1 <- n2
			n2 <- suma
		FinPara
		escribir "¿Usted desea producir una nuea serie nueva (S/N)?"
		leer continuar 
	    FinMientras
		Escribir "Fin de la Serie"
	FinAlgoritmo
