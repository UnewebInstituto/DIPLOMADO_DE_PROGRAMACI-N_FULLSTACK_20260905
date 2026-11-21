// Forma general de declaraciones:
// 1.) Declaración de dependencias
// 2.) Declaración de funciones
// 3.) Declaración de vareiables
// 4.) Declaración del cuerpo principal del programa
// Declaración de funciones
// +--- nombre de la función
// v
Función suma <- sumar(n1,n2)
	suma <- n1+n2
FinFunción

Función resta <- restar(n1,n2)
	resta <- n1-n2
FinFunción

Función multiplica <- multiplicar(n1,n2)
	multiplica <- n1*n2
FinFunción

Función divide <- dividir(n1,n2)
	Si (n2==0) Entonces
		Escribir 'Error: División por cero'
	SiNo
		divide <- (n1/n2)
	FinSi
FinFunción

// Declaración del algoritmo (Cuerpo principal)
Algoritmo ej16_funciones
	// Declararación de variables
	Definir a Como Entero
	Definir b Como Entero
	Definir opcion Como Entero
	Definir continuar Como Cadena
	continuar <- "S"
	Mientras continuar == "S" O continuar == "s" Hacer
		Escribir 'Ingrese el 1er. Valor:'
		Leer a
		Escribir 'Ingrese el 2do. Valor:'
		Leer b
		Escribir 'Indique la operación a efectuar'
		Escribir '1-Sumar'
		Escribir '2-Restar'
		Escribir '3-Multiplicar'
		Escribir '4-Dividir'
		Leer opcion
		Según opcion Hacer
			1:
				Escribir (sumar(a,b))
			2:
				Escribir (restar(a,b))
			3:
				Escribir (multiplicar(a,b))
			4:
				Escribir (dividir(a,b))
		FinSegún
		Escribir "¿Desea efectuar otra operación (S/N)?:"
		Leer continuar
	Fin Mientras
FinAlgoritmo
