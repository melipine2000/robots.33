Algoritmo Torneo_De_Robots
	Definir modeloR1, modeloR2, categoriaR1, categoriaR2 Como Caracter;
	Definir energiaR1, energiaR2, fuerzaR1, fuerzaR2 Como Entero;
	Definir velocidadR1, velocidadR2, iniciativaR1, iniciativaR2, danoR1, danoR2 Como Real;
	
	// ROBOT 1//
	modeloR1 <- "IronClad X";
	categoriaR1 <- "Pesado";
	energiaR1 <- 120;
	fuerzaR1 <- 85;
	velocidadR1 <- 4.2;
	
	//ROBOT 2//
	modeloR2 <- "SwiftBot Z";
	categoriaR2 <- "Ligero";
	energiaR2 <- 90;
	fuerzaR2 <- 60;
	velocidadR2 <- 7.8;
	
	Escribir "Robot 1: ", modeloR1;
	Escribir "Categoria: ", categoriaR1;
	Escribir "Energia: ", energiaR1;
	Escribir "Fuerza: ", fuerzaR1;
	Escribir "Velocidad: ", velocidadR1;
	
	Escribir " ";
	
	Escribir "Robot 2: ", modeloR2;
	Escribir "Categoria: ", categoriaR2;
	Escribir "Energia: ", energiaR2;
	Escribir "Fuerza: ", fuerzaR2;
	Escribir "Velocidad: ", velocidadR2;
	
	iniciativaR1 <- (fuerzaR1 * velocidadR1) / 10;
	iniciativaR2 <- (fuerzaR2 * velocidadR2) / 10;
	
	Escribir "Iniciativa R1: ", iniciativaR1;
	Escribir "Iniciativa R2: ", iniciativaR2;
	
	Si iniciativaR1 > iniciativaR2 Entonces
		Escribir modeloR1, " Ataca primero ";
	SiNo
		Escribir modeloR2, " Ataca primero "; 
	FinSi
	
	danoR1 <- fuerzaR1 * 0.75;
	danoR2 <- fuerzaR2 * 0.75;
	
	Si categoriaR2 = "Ligero" Entonces
		danoR1 <- danoR1 * 0.8;
	FinSi
	Si categoriaR1 = "Ligero" Entonces
		danoR2 <- danoR2 * 0.8;
	FinSi
	
	Escribir "Daño de R1: ", danoR1;
	Escribir "Daño de R2: ", danoR2;
	
	energiaR1 <- energiaR1 - danoR2;
	energiaR2 <- energiaR2 - danoR1;
	
	Escribir "Energia final R1: ", energiaR1;
	Escribir "Energia final R2: ", energiaR2;
	
	Si energiaR1 > energiaR2 Entonces
		Escribir modeloR1, " ¡Gana! ";
	SiNo
		Si energiaR2 > energiaR1 Entonces
			Escribir modeloR2 " ¡Gana! ";
		SiNo
			Escribir " Empate ";
		FinSi
	FinSi
FinAlgoritmo
