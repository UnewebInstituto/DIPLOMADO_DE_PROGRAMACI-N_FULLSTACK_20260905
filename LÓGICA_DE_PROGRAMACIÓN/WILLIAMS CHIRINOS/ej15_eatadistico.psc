Algoritmo  ej15_eatadistico
	//Definicion de estructuras de datos 
	//para almacenar hasta 100 valores 
	Dimensionar nombre[100]
	Dimensionar apellido[100]
	Dimensionar edad[100]
	Dimensionar sexo[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	
	//declaracion de la variable
	
	Definir i Como Entero
	Definir n Como Entero
	Definir continuar Como Caracter
	Definir sumaPeso Como Real
	Definir sumaEdad Como Real
	Definir sumaEstatura Como Real
	Definir contSexo Como Entero
	Definir reporte Como Caracter
	
	//Inicializacion de variable
	
	continuar <- "S"
	
	// Ciclo principal 
	
	Mientras continuar == "S" o continuar == "S" Hacer 
		sumaPeso<-0
		sumaEdad<-0
		sumaEstatura<-0
		contSexo<-0
		reporte<-'N'
		
		// Captura de daros para generar estadisticas 
		
		Mientras (n<=0 o n>100) hacer 
			Escribir 'Cuantas personas seran registradas en la encuesta'
			Leer n 
			si (n<=0 o n>100) Entonces
				escribir 'Error: El numero de personas, es un valor'
				escribir 'entre 1 y 100. Por favor intente de nuevo' 
			FinSi
		FinMientras
		
		i<- 0
		Mientras ( i < n ) Hacer 
			Escribir 'Ingreso de datos de la persona:' , (i+1) 
			Escribir 'nombre:'
			Leer nombre[i] 
			escribir 'apellido:'
			Leer apellido[i]
			
			sexo[i] <- ''
			Mientras ( sexo[i] <> 'F'y sexo[i] <> 'M') Hacer 
				escribir 'sexo (F/M):'
				Leer sexo[i] 
				Si ( sexo[i] <> 'F'y sexo[i] <> 'M') Entonces
					Escribir 'Error: Debe ingresar F o M '				
				FinSi
			FinMientras
			Si ( sexo[i] == 'F') Entonces
				contSexoF <- contSexoF + 1 
			Sino 
				contSexoM <- contSexoM + 1 
			FinSi
			
			edad[i] <- 0
			Mientras ( edad[i] <=0 o edad[i] >120) Hacer			
				escribir 'edad:'
				leer edad[i]
				Si ( edad[i] <=0 o edad[i] >120) Entonces
					escribir 'Error: Debe ingresar un valor entre 1 y 120'
				FinSi
			FinMientras
			sumaEdad <- sumaEdad + edad[i]
			
			estatura[i] <- -1
			Mientras ( estatura[i] <0 o estatura[i] >=3) Hacer				
				escribir 'estatura:'
				Leer estatura[i] 
				Si ( estatura[i] <0 o estatura[i] >=3) Entonces
					Escribir 'Error: Debe ingresar un valor entre 0 y 2.99'
				FinSi
			FinMientras
			sumaEstatura <- sumaEstatura + estatura[i]
			
			peso[i] <- 0
			Mientras ( peso[i] <=0 o peso[i] >= 200) Hacer 			
				escribir 'peso:'
				Leer peso[i] 
				Si ( peso[i] <=0 o peso[i] >= 200) Entonces
					Escribir 'Error: Debe ingresar un valor entre 0 y 199'
				FinSi
			FinMientras
			sumaPeso <- sumaPeso + peso[i] 			
			i <- i + 1 
		FinMientras
		Escribir 'Valores estadisticos obtenidos'
		Escribir '------------------------------'
		Escribir 'Media Aritmetica de Edad...........:' , sumaEdad/n
		Escribir 'Media Aritmetica de Estatura.......:' , sumaEstatura/n
		Escribir 'Cantidad de Mujeres en la Muestra..:' , contSexoF
		Escribir 'Porcentaje de Mujeres en la Muestra:' , contSexoF/n*100 , '%'
		Escribir 'Cantidad de Hombres en la Muestra..:' , contSexoM
		Escribir 'Porcentaje de Hombres en la Muestra:' , contSexoM/n*100 , '%'
		Escribir 'Total de personas en la muestra....:' , n
		Escribir 'Desea ver el detalle de las personas encuestadas (S/N):'
		Leer reporte
		Si ( reporte == 'S' o reporte == 's') Entonces
			Escribir 'Reporte de las personas encuentadas'
			Escribir '----------------------------------'
			Escribir ' Nombre, Apellido, Sexo, Edad, Peso, Estatura'
			Escribir '----------------------------------'
			Para i<-0 Hasta n-1 Con Paso 1 Hacer
				Escribir nombre[i] , ',', apellido[i] ,',', sexo[i] ,',', edad[i] ,',', peso[i] ,',', estatura[i] 
			FinPara
		FinSi		
		Escribir 'Desea efectuar el ingreso de nuevos datos (S/N):'
		Leer continuar 		
	FinMientras
	Escribir 'Fin del programa estadistico'
	
FinAlgoritmo
