Algoritmo Ejemplo_15_estadistico
	// definicion de estructura de datos
	// para almacenar hasta 100 valores
	Dimensionar nombre(100)
	Dimensionar apellidos(100)
	Dimensionar Sexo(100)
	Dimensionar edad(100)
	Dimensionar peso(100)
	Dimensionar estatura(100)
	// declaracion de variables
	Definir i Como Entero
	Definir n Como Entero
	Definir continuar Como Cadena
	Definir sumapeso Como Real
	Definir sumaedad Como Real
	Definir sumaestatura Como Real
	Definir contsexoF Como Entero
	Definir contsexoM Como Entero
	Definir reporte como caracter
	// inicializacion de variable
	continuar <- 'S'
	//Ciclo principal
	Mientras continuar=='s' O continuar=='S' Hacer
		sumapeso <- 0
		sumaedad <- 0
		sumaestatura <- 0
		contsexo <- 0
		reporte<-"N"
		//captura 
		Mientras (n<=0 O n>100) Hacer
			Escribir '¿cuantas personas seran registradas en la encuesta?'
			Leer n
			Si (n<=0 O n>100) Entonces
				Escribir 'error:el numero de personas, es un valor'
				Escribir 'entre 1 y 100. porfavor intente de nuevo.'
			FinSi
		FinMientras
		i <- 0
		Mientras (i<n) Hacer
			Escribir 'ingreso de datos de la persona:', (i+1)
			Escribir 'nombre:'
			Leer nombre[i]
			Escribir 'apellidos:[i]'
			Leer apellidos[i]
			Sexo[i] <- ''
			Mientras (Sexo[i]<>'F' Y Sexo[i]<>'M') Hacer
				Escribir ' SEXO (F/M):'
				Leer Sexo[i]
				Si (Sexo[i] <>'F' Y Sexo[i]<>'M') Entonces
					Escribir 'error: debe ingresar F o M'
				FinSi
			FinMientras
			//acumular cantidad por sexo
			SI (Sexo[i] == "F") Entonces
				contsexoF <- contsexoF + 1
			SiNo
				ContsexoM <- ContsexoM + 1
			FinSi
			edad[i] <- 0
			Mientras (edad[i]<=0 O edad[i]>=120) Hacer
				Escribir 'edad:'
				Leer edad[i]
				Si (edad[i]<=0 O edad[i]>=120) Entonces
					Escribir 'error:debe ingresar un valor entre 1 y 120'
				FinSi
			FinMientras
			sumaEdad = sumaEdad + edad[i]
			
			estatura[i] <- -1
			Mientras (estatura[i]<0 O estatura[i]>=3) Hacer
				Escribir 'estatura:'
				Leer estatura[i]
				Si (estatura[i]<0 O estatura[i]>=3) Entonces
					Escribir 'error: debe ingresar un valor entre 1 y 2.99'
				FinSi
			FinMientras
			sumaestatura <- sumaestatura + estatura[i]
			peso[i] <- 0
			Mientras (peso[i]<=0 O peso[i]>=200) Hacer
				Escribir 'peso:'
				Leer peso[i]
				Si (peso[i]<=0 O peso[i]>=200) Entonces
					Escribir 'error:debe ingresar un valor entre 0 y 199'
				FinSi
			FinMientras
			
			sumapeso <- sumapeso +peso[i]
			i <- i+1
		FinMientras
		Escribir "valores estadisticos obtenidos"
		Escribir "media aritmetica de edad..........:" , sumaEdad/n
		Escribir "media aritmetica de peso..........:" , sumaPeso/n
		Escribir "media aritmetica de estatura......:" , sumaEstatura/n
		Escribir "cantidad de mujeres en la muestra.:" , contSexoF
		Escribir "porcentaje mujeres en la muestra..:" , contSexoF/n*100, "%"
		Escribir "cantidad de hombres en la muestra.:" , contSexoM
		Escribir "porcentaje hombres en la muestra..:" , contSexoM/n*100, "%"
		Escribir "total personas en la muestra......:" , n
		
		Escribir  "desea ver el detalle de las personas encuestadas (S/N)?:"
		leer reporte
		//generacion de detalle
		si (reporte == "S" o reporte == "s") Entonces
		Escribir  "reporte de personas encuestadas"
		Escribir  "-------------------------------"
		Escribir  "nombre,apellido, sexo, edad, peso, estatura"
		Escribir  "-------------------------------------------"
		para i<-0 hasta n con paso 1 Hacer
			Escribir nombre[i], ',',apellido[i], ',',sexo[i], ',',edad[i], ',',peso[i], ',',estatura[i]
		FinPara
	FinSi
	
		Escribir '¿desea efectuar el ingreso de nuevos datos (S/N):'
		Leer continuar
	FinMientras
	Escribir 'fin del programa estadistico'
FinAlgoritmo
