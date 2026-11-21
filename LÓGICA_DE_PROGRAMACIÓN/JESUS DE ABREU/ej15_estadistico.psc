Algoritmo ej15_estadistico
	// definicion de estructura de datos
	// para almacenar hasta 100 valores
	Dimensionar nombre(100)
	Dimensionar apellido(100)
	Dimensionar sexo(100)
	Dimensionar edad(100)
	Dimensionar peso(100)
	Dimensionar estatura(100)
	// declaracion de variables
	Definir i Como Entero
	Definir n Como Entero
	Definir continuar Como Cadena
	Definir sumaPeso Como Real
	Definir sumaEdad Como Real
	Definir sumaEstatura Como Real
	Definir contSexoM Como Entero
	Definir contSexoF Como Entero
	Definir reporte Como Cadena
	// inicializacion de varibles
	continuar <- 'S'
	Mientras continuar=='s' O continuar=='S' Hacer
		sumaPeso <- 0
		sumaEdad <- 0
		sumaEstatura <- 0
		contSexoM <- 0
		contSexoF <- 0
		reporte <- 'N'
		Mientras (n<=0 O n>100) Hacer
			Escribir '¿cuantas personas seran registradas en la encuesta?'
			Leer n
			Si (n<=0 O n>100) Entonces
				Escribir 'ERROR: el numero de personas, es un valor'
				Escribir 'entre 1 y 100 porfavor intente de nuevo.'
			FinSi
		FinMientras
		i <- 0
		Mientras (i<n) Hacer
			Escribir 'Ingreso de datos de la persona:', (i+1)
			Escribir 'NOMBRE:'
			Leer nombre[i]
			Escribir 'APELLIDO:'
			Leer apellido[i]
			sexo[i] <- ''
			Mientras sexo[i]<>'F' Y sexo[i]<>'M' Hacer
				Escribir 'SEXO (F/M):'
				Leer sexo[i]
				Si (sexo[i]<>'F' Y sexo[i]<>'M') Entonces
					Escribir 'ERROR: Debe ingresar F o M '
				FinSi
			FinMientras
			Si (sexo[i]=='F') Entonces
				contSexoF <- contSexoF+1
			SiNo
				contSexoM <- contSexoM+1
			FinSi
			edad[i] <- 0
			Mientras (edad[i]<=0 O edad[i]>120) Hacer
				Escribir 'EDAD:'
				Leer edad[i]
				Si (edad[i]<=0 O edad[i]>120) Entonces
					Escribir 'ERROR: Debe ingresar un valor entre 1 y 120'
				FinSi
			FinMientras
			sumaEdad <- sumaEdad+edad[i]
			estatura[i] <- -1
			Mientras (estatura[i]<0 O estatura[i]>=3) Hacer
				Escribir 'ESTATURA:'
				Leer estatura[i]
				Si (estatura[i]<0 O estatura[i]>=3) Entonces
					Escribir 'ERROR: Debe ingresar un valor entre 1 y 2.99'
				FinSi
			FinMientras
			sumaEstatura <- sumaEstatura+estatura[i]
			peso[i] <- 0
			Mientras (peso[i]<=0 O peso[i]>=200) Hacer
				Escribir 'PESO:'
				Leer peso[i]
				Si (peso[i]<=0 O peso[i]>=200) Entonces
					Escribir 'ERROR: Debe ingresar un valor entre 1 y 199'
				FinSi
			FinMientras
			sumaPeso <- sumaPeso+peso[i]
			i <- i+1
		FinMientras
		Escribir 'valores estadisticos obtenidos.'
		Escribir '-------------------------------'
		Escribir 'media aritmetica de edad...........:', sumaEdad/n
		Escribir 'media aritmetica de peso...........:', sumaPeso/n
		Escribir 'media aritmetica de estatura.......:', sumaEstatura/n
		Escribir 'cantidad de mujeres en la muestra..:', contSexoF
		Escribir 'porcentaje mujeres en la muestra...:', contSexoF/n*100, '%'
		Escribir 'cantidad de hombres en la muestra..:', contSexoM
		Escribir 'porcentaje hombres en la muestra...:', contSexoM/n*100, '%'
		Escribir 'total de personas en la muestra ...:', n
		Escribir '¿Desea ver el detalle de las personas encuestadas(S/N)?:'
		Leer reporte
		Si (reporte=='S' O reporte=='s') Entonces
			Escribir 'Reporte de personas encuestadas'
			Escribir '--------------------------------'
			Escribir 'Nombre , apellido, sexo, estatura, peso'
			Escribir '----------------------------------------'
			Para i<-0 Hasta n-1 Con Paso 1 Hacer
				Escribir nombre[i], ',', apellido[i], ',', sexo[i], ',', edad[i], ',', peso[i], ',', estatura[i]
			FinPara
		FinSi
		Escribir '¿desea continuar el ingreso de nuevos datos (S/N)'
		Leer continuar
	FinMientras
	Escribir 'fin del programa estadistico'
FinAlgoritmo
