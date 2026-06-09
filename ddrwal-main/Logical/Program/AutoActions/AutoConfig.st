
ACTION AutoConfig:
	
	IF (diStartMode) AND (diLetter <> 0) THEN
		ChosenLetter := diLetter;
		XAxisParameters.Velocity := X_MEASURE_VELOCITY;
		MpAxis_X.MoveVelocity := TRUE;
		Mode := MEASURE_AUTO;
	ELSE
		diStartMode := FALSE;
		Mode := INACTIVE;
	END_IF;
	
END_ACTION
