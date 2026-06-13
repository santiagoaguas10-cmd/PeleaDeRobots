Algoritmo TorneoDeRobots
	
		Definir nombre1,nombre2 Como Cadena
		Definir energia1,energia2 Como Real
		Definir fuerza1,fuerza2 Como Real
		Definir velocidad1,velocidad2 Como Real
		Definir iniciativa1,iniciativa2 Como Real
		Definir danio Como Real
		Definir ronda Como Entero
		Definir esquiva Como Entero
		
		Escribir "================================="
		Escribir "      TORNEO DE ROBOTS"
		Escribir "================================="
		
		Escribir ""
		Escribir "DATOS DEL ROBOT 1"
		
		Escribir "Nombre:"
		Leer nombre1
		
		Escribir "Energia:"
		Leer energia1
		
		Escribir "Fuerza:"
		Leer fuerza1
		
		Escribir "Velocidad:"
		Leer velocidad1
		
		Escribir ""
		Escribir "DATOS DEL ROBOT 2"
		
		Escribir "Nombre:"
		Leer nombre2
		
		Escribir "Energia:"
		Leer energia2
		
		Escribir "Fuerza:"
		Leer fuerza2
		
		Escribir "Velocidad:"
		Leer velocidad2
		
		ronda <- 1
		
		Mientras energia1 > 0 Y energia2 > 0 Y ronda <= 50 Hacer
			
			Escribir ""
			Escribir "================================="
			Escribir "RONDA ", ronda
			Escribir "================================="
			
			iniciativa1 <- fuerza1 + velocidad1
			iniciativa2 <- fuerza2 + velocidad2
			
			Si iniciativa1 >= iniciativa2 Entonces
				
				Escribir nombre1, " ataca primero"
				
				esquiva <- Aleatorio(1,100)
				
				Si esquiva <= velocidad2 / 4 Entonces
					Escribir nombre2, " esquivo el ataque"
				Sino
					danio <- fuerza1 * Aleatorio(70,100) / 100
					energia2 <- energia2 - danio
					
					Escribir nombre1, " causa ", danio, " de daño"
				FinSi
				
				Si energia2 > 0 Entonces
					
					esquiva <- Aleatorio(1,100)
					
					Si esquiva <= velocidad1 / 4 Entonces
						Escribir nombre1, " esquivo el contraataque"
					Sino
						danio <- fuerza2 * Aleatorio(70,100) / 100
						energia1 <- energia1 - danio
						
						Escribir nombre2, " contraataca"
						Escribir nombre2, " causa ", danio, " de daño"
					FinSi
					
				FinSi
				
			Sino
				
				Escribir nombre2, " ataca primero"
				
				esquiva <- Aleatorio(1,100)
				
				Si esquiva <= velocidad1 / 4 Entonces
					Escribir nombre1, " esquivo el ataque"
				Sino
					danio <- fuerza2 * Aleatorio(70,100) / 100
					energia1 <- energia1 - danio
					
					Escribir nombre2, " causa ", danio, " de daño"
				FinSi
				
				Si energia1 > 0 Entonces
					
					esquiva <- Aleatorio(1,100)
					
					Si esquiva <= velocidad2 / 4 Entonces
						Escribir nombre2, " esquivo el contraataque"
					Sino
						danio <- fuerza1 * Aleatorio(70,100) / 100
						energia2 <- energia2 - danio
						
						Escribir nombre1, " contraataca"
						Escribir nombre1, " causa ", danio, " de daño"
					FinSi
					
				FinSi
				
			FinSi
			
			Si energia1 < 0 Entonces
				energia1 <- 0
			FinSi
			
			Si energia2 < 0 Entonces
				energia2 <- 0
			FinSi
			
			Escribir ""
			Escribir "ENERGIA ACTUAL"
			Escribir nombre1, ": ", energia1
			Escribir nombre2, ": ", energia2
			
			ronda <- ronda + 1
			
		FinMientras
		
		Escribir ""
		Escribir "================================="
		Escribir "RESULTADO FINAL"
		Escribir "================================="
		
		Si energia1 <= 0 Entonces
			Escribir nombre2, " ES EL GANADOR"
		Sino
			
			Si energia2 <= 0 Entonces
				Escribir nombre1, " ES EL GANADOR"
			Sino
				
				Escribir "SE ALCANZO EL LIMITE DE 50 RONDAS"
				
				Si energia1 > energia2 Entonces
					Escribir nombre1, " GANA POR TENER MAS ENERGIA"
				Sino
					
					Si energia2 > energia1 Entonces
						Escribir nombre2, " GANA POR TENER MAS ENERGIA"
					Sino
						Escribir "EMPATE TOTAL"
					FinSi
					
				FinSi
				
			FinSi
			
		FinSi
		
FinAlgoritmo
