Algoritmo ejemplo11_tabla_de_multiplicar
	// declaracion de variable
	Definir i Como Entero
	Definir j Como Entero
	Definir m Como Entero
	Definir n Como Entero
	// inicializacion de variables
	m <- 9
	n <- 9
	i <- 1
	Mientras i<=m Hacer
		Escribir 'tabla de multiplicar del', i
		j <- 1
		Mientras j<=n Hacer
			Escribir i, 'x', j, '=', i*j
			j <- j+1
		FinMientras
		i <- i+1
		Escribir ' '
	FinMientras
FinAlgoritmo
