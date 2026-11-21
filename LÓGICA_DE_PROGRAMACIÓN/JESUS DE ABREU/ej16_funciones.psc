// formar general de declaraciones:
// 1.)declaracion de dependecias
// 2.)declaracion de funciones
// 3.)declaracion de variables
// 4.)declaracion del cuerpo del Algoritmo
Función suma <- sumar(n1,n2)
	suma <- n1+n2
FinFunción

Función resta <- restar(n1,n2)
	resta <- n1-n2
FinFunción

Función multiplica <- multiplicar(n1,n2)
	multiplica <- n1*n2
FinFunción

Función divide <- dividir (n1,n2)
	Si (n2==0) Entonces
		Escribir 'ERROR:division por cero'
	SiNo
		divide <- n1/n2
	FinSi
FinFunción

// declaracion del Algoritmo
Algoritmo ej16_funciones
	// declaracion de variables
	Definir a Como Entero
	Definir b Como Entero
	Definir continuar Como Cadena
	Definir opcion Como Entero
	continuar <- 's'
	Mientras continuar=='S' O continuar=='s' Hacer
		Escribir 'ingrese el 1er. valor'
		Leer a
		Escribir 'ingrese el 2do. valor'
		Leer b
		Escribir 'indique la operacion a efectuar'
		Escribir '1-sumar'
		Escribir '2-restar'
		Escribir '3-multiplicar'
		Escribir '4-dividir'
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
		Escribir '¿Desea efectuar otra operacion (S/N)?:'
		Leer continuar
	FinMientras
FinAlgoritmo
