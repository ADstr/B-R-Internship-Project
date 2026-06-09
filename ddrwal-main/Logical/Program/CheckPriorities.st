
ACTION CheckPriorities: 
	
	IF MpCncFlex_0.Error THEN
		CncState := CNC_ALARM;
		Mode := INACTIVE;
	END_IF;
	
	IF NOT diPowerON THEN
		CncState := CNC_DISABLED;
		Mode := INACTIVE;
	END_IF;
	
	IF diEmergency THEN
		MpCncFlex_0.Stop := TRUE;
		diEmergency := FALSE;
		Mode := EMERGENCY;
	END_IF;
	
	isModeAuto := (Mode = AUTO_CONFIGURATION) OR (Mode = AUTO_PREPARE) OR (Mode = ENGRAVING_LETTER) OR (Mode = MEASURE_AUTO) OR (Mode = START_ENGRAVING);
	
	IF diStopAuto  THEN
		diStartMode := FALSE;
		diStopAuto := FALSE;
	END_IF
		
END_ACTION
