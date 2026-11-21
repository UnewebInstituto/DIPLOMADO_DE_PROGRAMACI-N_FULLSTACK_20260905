Algoritmo ej15_estadistico
	// Definición de estructuras de datos
	// para almacenar hasta 100 valores
	Dimensionar nombre(100)
	Dimensionar apellido(100)
	Dimensionar sexo(100)
	Dimensionar edad(100)
	Dimensionar peso(100)
	Dimensionar estatura(100)
	// Declaración de variables
	Definir i Como Entero
	Definir n Como Entero
	Definir continuar Como Cadena
	Definir sumaPeso Como Real
	Definir sumaEdad Como Real
	Definir sumaEstatura Como Real
	Definir contSexoF Como Entero
	Definir contSexoM Como Entero
	Definir reporte Como Caracter
	// Inicialiazación de variable
	continuar <- 'S'
	// Ciclo principal
	Mientras continuar=='S' O continuar=='s' Hacer
		// Inicialización de variables internas
		sumaPeso<-0
		sumaEdad<-0
		sumaEstatura<-0
		contSexoF<-0
		contSexoM<-0
		reporte<-"N"
		// Captura de datos para generar estadísticas
		// Validación del número de personas a ingresar
		Mientras (n<=0 O n>100) Hacer
			Escribir '¿Cuántas personas serán registradas en la encuesta?'
			Leer n
			Si (n<=0 O n>100) Entonces
				Escribir 'Error: El número de personas, es un valor'
				Escribir 'entre 1 y 100. Por favor intente de nuevo.'
			FinSi
		FinMientras
		i <- 0
		Mientras (i<n) Hacer
			Escribir 'Ingreso de Datos de la Persona: ', (i+1)
			Escribir 'NOMBRE:'
			Leer nombre[i]
			Escribir 'APELLIDO:'
			Leer apellido[i]
			sexo[i] <- ""
			Mientras (sexo[i] <> "F" Y sexo[i] <> "M") Hacer
				Escribir 'SEXO (F/M):'
				Leer sexo[i]
				Si (sexo[i] <> "F" Y sexo[i] <> "M") Entonces
					Escribir "Error: Debe ingresar F o M"
				FinSi
			FinMientras
			// Acumular cantidad por sexo
			Si (sexo[i] == "F") Entonces
				contSexoF <- contSexoF + 1
			SiNo
				contSexoM <- contSexoM + 1
			FinSi
			
			edad[i] <- 0
			Mientras (edad[i] <=0 O edad[i] > 120) Hacer
				Escribir 'EDAD:'
				Leer edad[i]
				Si (edad[i] <=0 O edad[i] > 120) Entonces
					Escribir "Error: Debe ingresar un valor entre 1 y 120."
				FinSi
			FinMientras
			// Acumular por edad
			sumaEdad <- sumaEdad + edad[i]
			
			estatura[i] <- -1
			Mientras (estatura[i] < 0 O estatura[i] >= 3) Hacer
				Escribir 'ESTATURA:'
				Leer estatura[i]
				Si (estatura[i] <0 O estatura[i] >= 3) Entonces
					Escribir "Error: Debe ingresar un valor entre 0 y 2.99"
				FinSi
			FinMientras
			// Acumular por estatura
			sumaEstatura <-  sumaEstatura + estatura[i]
			
			peso[i] <- 0
			Mientras (peso[i] <= 0 O peso[i] >= 200) Hacer
				Escribir 'PESO:'
				Leer peso[i]
				Si (peso[i] <= 0 O peso[i] >= 200) Entonces
					Escribir "Error: Debe ingresar un valor entre 0 y 199"
				FinSi
			FinMientras
			// Acumular por peso
			sumaPeso <- sumaPeso + peso[i]
			
			i <- i+1
		FinMientras
		// Generación de resumen
		Escribir "Valores estadísticos obtenidos."
		Escribir "-------------------------------"
		Escribir "Media aritmética de Edad..........: " , sumaEdad/n
		Escribir "Media aritmética de Peso..........: " , sumaPeso/n
		Escribir "Media aritmética de Estatura......: " , sumaEstatura/n
		Escribir "Cantidad de Mujeres en la muestra.: " , contSexoF
		Escribir "Porcentaje Mujeres en la muestra..: " , contSexoF/n*100, "%"
		Escribir "Cantidad de Hombres en la muestra.: " , contSexoM
		Escribir "Porcentaje Hombres en la muestra..: " , contSexoM/n*100, "%"
		Escribir "Total personas en la muestra......: " , n
		Escribir "¿Desea ver el detalle de las personas encuestadas (S/N)?:"
		leer reporte
		// Generación de detalle
		Si (reporte == "S" O reporte == "s") Entonces
			Escribir "Reporte de personas encuestadas."
			Escribir "--------------------------------"
			Escribir "Nombre, Apellido, Sexo, Edad, Peso, Estatura"
			Escribir "--------------------------------------------"
			Para i<-0 Hasta n-1 Con Paso 1 Hacer
				Escribir nombre[i],',',apellido[i],',',sexo[i],',',edad[i],',',peso[i],',',estatura[i]
			FinPara
		Fin si
		Escribir '¿Desea efectuar el ingreso de nuevos datos (S/N)?:'
		Leer continuar
	FinMientras
	Escribir 'Fin del programa estadístico'
FinAlgoritmo

