
ACTION MeasureObject: 
	
	//Zbieranie danych z czujnika
	IF outRSensor AND NOT inMeasure THEN
						
		ObjectStart := MpAxis_X.Position;
		inMeasure := TRUE;
						
	ELSIF outFSensor AND inMeasure THEN
						
		inMeasure := FALSE;
		MpAxis_X.MoveVelocity := FALSE;
		
		//Obliczanie dlugosci obiektu i pozycji jego srodka
		ObjectWidth := MpAxis_X.Position - ObjectStart;
		ObjectCentre := MpAxis_X.Position - ObjectWidth/2;
		isObjectLongEnough := ObjectWidth > (LettersWidth[diLetter] + 40 );
		
		// jesli mozna grawerowac przemiesc obiekt by byl wysrodkowany do osii Y jak nie to odrzuc obecny i pobierz nastepny
		IF isObjectLongEnough THEN
			XAxisParameters.Position := ObjectCentre - LettersWidth[ChosenLetter]/2;
			MpAxis_X.MoveAbsolute := TRUE;
			Mode := AUTO_PREPARE;
		ELSE
			Homing;
			Mode := AUTO_CONFIGURATION;
		END_IF;
	END_IF;

END_ACTION
