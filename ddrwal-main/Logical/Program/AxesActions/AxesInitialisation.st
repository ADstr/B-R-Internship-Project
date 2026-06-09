
ACTION AxesInitialisation:
	
	MpCncFlex_0.Enable := TRUE;
	MpCncFlex_0.Override := 100.0;
	CncParameters.ProgramName := 'CncProg';
	
	MpAxis_X.Enable := TRUE;
	MpAxis_Y.Enable := TRUE;
	MpAxis_Z.Enable := TRUE;
	MpAxis_S.Enable := TRUE;
	
	CncAxes.MpBasics[0] := MpAxis_X;
	CncAxes.MpBasics[1] := MpAxis_Y;
	CncAxes.MpBasics[2] := MpAxis_Z;
	CncAxes.MpBasics[3] := MpAxis_S;
	
	ManualPositioning.diPos[0] := XY_HOME_POS;
	ManualPositioning.diPos[1] := XY_HOME_POS;
	ManualPositioning.diPos[2] := Z_HOME_POS;
END_ACTION
