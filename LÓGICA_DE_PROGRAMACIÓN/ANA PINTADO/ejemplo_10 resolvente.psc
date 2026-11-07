Algoritmo eje10_resolvente 
	//declaracion de variables
	definir continuar como caracter 
	definir a como real 
	definir b como real 
	definir c como real 
	definir x1 como real 
	definir x2 como real 
	definir subRadical Como Real
	// iniaizacion de variables 
	continuar <-"s" 
	mientras continuar == "S" O continuar =="s" hacer 
		escribir "ingrese valor de a"
		leer a 
		si a ==0 entonces
			escribir "error: a debe ser diferente a 0"
		SiNo
			escribir "ingrese el valor b "
			leer b 
			escribir "ingrese valor c"
			leer c 
			subradical <- b * b -4 * a * c
			si subradical < 0 entonces 
				escribir "error : expresion subradical debe ser >= 0" 
			SiNo
				x1<- ( -b + Raiz (subradical ))/2*a
				x2<- ( -b - Raiz (subradical ))/2*a
				escribir "X1:", x1 
				escribir "X2:", x2
			FinSi
		FinSi 
		escribir "¿desea efectuar un nuevo calcula s/n?"
		leer continuar
	fin mientras 
	Escribir "fin del programa"

	
FinAlgoritmo
