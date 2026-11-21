//Forma general 
//declaracion de funciones 
Funcion suma <- sumar(n1,n2) 
	suma<- n1+n2 
FinFuncion
Funcion resta <- restar(n1,n2)
	resta <- n1-n2 	
FinFuncion
Funcion multiplica <- multiplicar(n1,n2)
	multiplica <- n1*n2
FinFuncion
Funcion Divide <- Dividir(n1,n2)
	si (n2==0) Entonces
		Escribir 'Error: Division por cero'
	SiNo
		divide <- ( n1/n2)
		
	FinSi
FinFuncion
Proceso ej16_funciones
	// Declaracion de Variables
	Definir a Como Entero
	Definir b Como Entero
	Definir opcion Como Entero	
	Definir continuar como cadena
	continuar <- 'S'
	mientras continuar == 'S'o continuar == 's' hacer 
		
	
		Escribir 'Ingrese el 1er. Valor'
		Leer a
		Escribir  'Ingrese el 2do. Valor'
		Leer b 
		Escribir 'Indique la operacion a efectuar'
		Escribir '1-Sumar'
		Escribir '2-Restar'
		Escribir '3-Multiplicar'
		Escribir '4-Dividir'
		Leer opcion
		Segun opcion 
			1:escribir (sumar(a,b) )
			2: escribir ( restar(a,b) )
			3: escribir ( multiplicar(a,b) )
			4: escribir ( dividir(a,b) ) 
		FinSegun
		Escribir 'Desea efectuar otra operacion (S/N)'
		Leer continuar
FinMientras
	
	
FinProceso
