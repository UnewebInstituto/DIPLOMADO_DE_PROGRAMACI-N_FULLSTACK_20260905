Algoritmo ej11_tabla_multiplicar
	// Declaracion de varaibles
	Definir i Como Entero
	Definir j Como Entero
	Definir m Como Entero
	Definir n Como Entero
	// Inicializacion de variables
	m <- 9
	n <- 9
	i <- 1
	Mientras i<=m Hacer
		Escribir 'Tabla de multiplicar', i
		j <- 1
		Mientras j<=n Hacer
			Escribir i, 'x', j, '=', i*j
			j <- j+1
		FinMientras
		i <- i+1
		Escribir ' '
	FinMientras
FinAlgoritmo
