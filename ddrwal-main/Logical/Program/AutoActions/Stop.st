
ACTION Stop: 
	IF outRSensor OR outFSensor THEN
		Mode := OBJECT_DISSAPEARED;
		
	ELSIF NOT diStop THEN
		diStartMode := FALSE;
		
		IF (Mode = STOP_AUTO) THEN
			MpCncFlex_0.Continue;
			Mode := START_ENGRAVING;
		ELSE
			MpAxis_X.MoveVelocity := TRUE;
			Mode := MEASURE_AUTO;
		END_IF
		
	END_IF;
	
END_ACTION
