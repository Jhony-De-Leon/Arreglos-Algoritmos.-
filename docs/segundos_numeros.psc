Algoritmo sin_titulo
	Definir n, x, mayor1, mayor2, menor1, menor2 Como Entero
	
	Escribir "Ingrese el tamaño del Vector" 
	Leer n
	Dimension vector[n]
	
	Para x = 1 Hasta n Con Paso 1 Hacer 
		Escribir "Ingrese un numero"
		Leer vector(x)
	FinPara
	
	Para x = 1 Hasta n Con Paso 1 Hacer
		
		Si x == 1 Entonces
			mayor1 = vector(x)
			mayor2 = vector(x)
			menor1 = vector(x)
			menor2 = vector(x)
		SiNo
			
			// Para encontrar el Segundo mayor
			Si vector(x) > mayor1 Entonces
				mayor2 = mayor1
				mayor1 = vector(x)
			SiNo
				Si vector(x) > mayor2 Y vector(x) <> mayor1 Entonces
					mayor2 = vector(x)
				FinSi
			FinSi
			
			// Para encontrar el Segundo menor
			Si vector(x) < menor1 Entonces
				menor2 = menor1
				menor1 = vector(x)
			SiNo
				Si vector(x) < menor2 Y vector(x) <> menor1 Entonces
					menor2 = vector(x)
				FinSi
			FinSi
			
		FinSi
		
	FinPara
	
	Escribir "El segundo numero mayor es: ", mayor2
	Escribir "El segundo numero menor es: ", menor2
	// Explicación breve: por que mantiene actualizadas 4 variables mientras recorre el arreglo una sola vez
	// Analisis de complejidad: Tiempo: el trabajo crece segun el tamaño del arreglo (cantidad de numeros que ingresemos)
	// Espacio: solo tenemos 4 variables siempre se analizaran las mismas.
FinAlgoritmo
