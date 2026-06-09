
ACTION AxesConfiguration: 
	MpCncFlex_0.MpLink 			:= ADR(gCncXYZS);
	MpCncFlex_0.Parameters 		:= ADR(CncParameters);
	MpCncFlex_0();
	
	MpAxis_X.MpLink     		:= ADR(gAxisQX);
	MpAxis_X.Parameters 		:= ADR(XAxisParameters);
	CncAxes.Parameters[0] 		:= XAxisParameters;
	XAxisParameters.Homing.Mode	:= mcHOMING_DEFAULT;
	MpAxis_X();
	
	MpAxis_Y.MpLink     		:= ADR(gAxisQY);
	MpAxis_Y.Parameters 		:= ADR(YAxisParameters);
	CncAxes.Parameters[1] 		:= YAxisParameters;
	YAxisParameters.Homing.Mode	:= mcHOMING_DEFAULT;
	YAxisParameters.Velocity 	:= X_MEASURE_VELOCITY;
	MpAxis_Y();
	
	MpAxis_Z.MpLink     		:= ADR(gAxisQZ);
	MpAxis_Z.Parameters 		:= ADR(ZAxisParameters);
	CncAxes.Parameters[2] 		:= ZAxisParameters;
	ZAxisParameters.Homing.Mode	:= mcHOMING_DEFAULT;
	ZAxisParameters.Velocity 	:= X_MEASURE_VELOCITY;
	MpAxis_Z();
	
	MpAxis_S.MpLink     		:= ADR(gAxisQS);
	MpAxis_S.Parameters 		:= ADR(SAxisParameters);
	CncAxes.Parameters[3] 		:= SAxisParameters;
	MpAxis_S();
	SAxisParameters.Velocity 	:= S_VELOCITY;
END_ACTION
