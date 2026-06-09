
ACTION CheckIfReady:
	ManualConfig.ChosenPos := ManualConfig.diPos;
	ManualConfig.ChosenVel := ManualConfig.diVel;
	ActualPoseAction;
	isNewDestination := ManualConfig.ChosenPos <>ActualPose;;
	isManualReady := diStartMode AND (ManualConfig.diAxis<>3) AND (ManualConfig.ChosenVel <> 0) AND isNewDestination;
	
	IF isManualReady THEN
		ManualConfig.ChosenAxis  := ManualConfig.diAxis;
		
		IF diJog THEN
			Mode := PREPARE_JOG;
		ELSE
			Mode := MANUAL_START;
		END_IF
		
	ELSE
		diStartMode := FALSE;
		Mode := INACTIVE;
	END_IF
END_ACTION
