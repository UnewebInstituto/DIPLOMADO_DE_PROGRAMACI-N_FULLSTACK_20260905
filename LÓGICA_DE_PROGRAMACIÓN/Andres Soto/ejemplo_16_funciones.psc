//forma general de declaraciones:
//1.) declaracion de dependencias
//2.) declaracion de funciones
//3.) declaracion de variables
//4.) declaracion del cuerpo  cuerpo principal del programa
//declaracion de funciones
//                +-- nombre de la funcion
//                v
funcion suma <- sumar(n1,n2)
	suma <- n1 + n2
FinFuncion
funcion resta <- restar(n1,n2)
	resta <- n1 - n2
FinFuncion

funcion multiplica <- multiplicar(n1,n2)
	multiplica <- n1 * n2
FinFuncion

funcion divide <- dividir(n1,n2)
	si (n2==0) Entonces
		Escribir  "Error: division por cero"
	SiNo
		divide <- (n1 / n2)
	FinSi
FinFuncion

//declaracion del algoritmo (cuerpo principal)
Algoritmo ejemplo_16_funciones
	//declaracion de variables
	Definir  a Como Entero
	definir b Como Entero
	definir opcion Como Entero
	definir contunuar Como Cadena
	continuar<- 's'
	Mientras continuar=='S' O continuar=='s' Hacer
	   Escribir  "Ingrese el 1er. valor:"
	   leer a
	   Escribir  "Ingrese el 2er. valor:"
	   Leer b
	   Escribir " Indique la operacion efectuar"
	   Escribir "1-Sumar"
	   Escribir "2-Restar"
	   Escribir "3-Multip´licar"
	   Escribir "4-Dividir"
	   leer opcion
	   Segun opcion Hacer
		   1:
			   Escribir(sumar(a,b))
		   2:
			   Escribir(restar(a,b))	
		   3:
			   Escribir(multiplicar(a,b))
		   4:
			   Escribir(dividir(a,b))	
	   FinSegun
	   escribir "¿Desea efectuar otra operacion (S/N)?:"
	   leer continuar
   fin mientras
FinAlgoritmo
