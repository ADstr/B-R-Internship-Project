
ACTION PrepareMove:
	ResetMoveAbsolute;
	CncAxes.MpBasics[3].MoveVelocity := diSAxisOn;	
//	CncAxes.Parameters[ManualConfig.ChosenAxis].Velocity := ManualConfig.ChosenVel;
//	CncAxes.Parameters[ManualConfig.ChosenAxis].Position := ManualConfig.ChosenPos;
//	CncAxes.MpBasics[ManualConfig.ChosenAxis].MoveAbsolute := TRUE;
	CASE ManualConfig.ChosenAxis OF
		0:
			XAxisParameters.Velocity := ManualConfig.ChosenVel;
			XAxisParameters.Position := ManualConfig.ChosenPos;
			MpAxis_X.MoveAbsolute := TRUE;
		1:
			YAxisParameters.Velocity := ManualConfig.ChosenVel;
			YAxisParameters.Position := ManualConfig.ChosenPos;
			MpAxis_Y.MoveAbsolute := TRUE;
		2:
			ZAxisParameters.Velocity := ManualConfig.ChosenVel;
			ZAxisParameters.Position := ManualConfig.ChosenPos;
			MpAxis_Z.MoveAbsolute := TRUE;

	END_CASE;
	
END_ACTION
