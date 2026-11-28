//Forma general de declaraciones:
//1.) Declaraciòn de dependencias
//2.) Declaraciòn de funciones
//3.) Declaraciòn de variables
//4.) Declaraciòn del cuerpo principal del programa

//                 +---Nombre de la funciòn
//                 v
//
Funcion suma <- sumar (n1,n2)
	suma <- n1 + n2
FinFuncion
Funcion resta <- restar (n1,n2)
	resta <- n1 - n2
FinFuncion
Funcion multiplica <- multiplicar (n1,n2)
	multiplica <- n1 * n2
FinFuncion
Funcion divide <- dividir (n1,n2)
	si (n2==0) Entonces
		Escribir 'Error:Divisiòn por cero'
	SiNo
		divide <- (n1/n2)
	FinSi
FinFuncion

//Declaraciòn del algoritmo (Cuerpo principal)
Algoritmo ej16_funciones
	//Declaraciòn de variables
	Definir a Como Entero
	Definir b Como Entero
	Definir opcion Como Entero
	Definir continuar Como Cadena
	continuar <- 'S'
	Mientras continuar == "S" O continuar == "s" Hacer
	Escribir 'Ingrese el 1er. valor'
	Leer a
	Escribir 'Ingrese el 2do. valor'
	Leer b
	Escribir 'Indique la operaciòn a efectuar'
	Escribir '1- Sumar'
	Escribir '2-Restar'
	Escribir '3-Multiplicar'
	Escribir '4-Dividir'
	Leer opcion
	Segun opcion Hacer
		1: Escribir (sumar(a,b))
			
		2: Escribir (restar(a,b))
			
		3: Escribir (multiplicar(a,b))
			
		4: Escribir (dividir(a,b))
	FinSegun
	Escribir '¿Desea efectuar otra operaciòn (S/N)?:'
	Leer continuar
FinMientras
FinAlgoritmo
