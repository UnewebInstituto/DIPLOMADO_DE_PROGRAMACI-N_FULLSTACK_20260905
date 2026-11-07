Algoritmo Ejemplo11_tabla_de_multiplicar
	//Declaracion de variables 
	definir i Como Entero
	definir j Como Entero
	definir m Como Entero
	definir n Como Entero
	//Inicializacion de variables
	m <- 9
	n <- 9
	i <- 1
	Mientras i <= m Hacer
		escribir "tabla de multiplicar del ", i 
		j <- 1
		mientras j <= n hacer 
			escribir i,"x",j , "=" i *j 
		j <- j +1
	FinMientras
	i <- i +1
	escribir " "
FinMientras
FinAlgoritmo
