//Forma general de declaraciones:
//1.) Declaracion de dependencias
//2.) Declaracion de funciones
//3.)Declaracion de variables
//4.)Declaracion del cuerpo Principal del Programa

Funcion   Suma <- sumar(n1,n2)
	suma <- n1 + n2
FinFuncion
Funcion   resta <- restar(n1,n2)
	resta <- n1 - n2
FinFuncion
Funcion   multiplica <- multiplicar(n1,n2)
	multiplica <- n1 * n2
FinFuncion
Funcion   divide <- dividir(n1,n2)
	si (n2==0) entonces 
		Escribir "Error: División por cero"
	sino
		dive <- (n1 / n2)
	FinSi
	dive <- n1 / n2
FinFuncion

//declaracion del algoritmo (cuerpo principal)
Algoritmo ejemplo16_funciones
	Definir a Como Entero
	Definir b Como Entero
	Definir opcion Como Entero
	Definir resultado Como Caracter
	
	Definir  continuar Como Caracter
	
	continuar <- 'S'
	
	Mientras continuar == 'S' O continuar == 's' Hacer
		Escribir "ingrese el 1er. valor:"
		leer a
		
		Escribir  "ingrese el 2do. valor:"
		leer b
		
		Escribir "indique la operacion a efectuar"
		Escribir "1-Sumar"
		Escribir "2-Restar"
		Escribir "3-Multiplicar"
		Escribir "4-Dividir"
		leer opcion
		segun opcion
			1:escribir(sumar(a,b))
			2:escribir(restar(a,b))
			3:escribir(multiplicar(a,b))
			4:escribir(dividir(a,b))
		FinSegun
		
		Escribir "¿Desea efectuar otra operación (S/N)"
		Leer continuar
	FinMientras

	
FinAlgoritmo