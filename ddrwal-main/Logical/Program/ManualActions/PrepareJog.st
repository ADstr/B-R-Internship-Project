
ACTION PrepareJog: 
	CncAxes.MpBasics[3].MoveVelocity := diSAxisOn;
	CASE ManualConfig.ChosenAxis OF
		0:
			XAxisParameters.Jog.Velocity := ManualConfig.ChosenVel;
			MpAxis_X.JogPositive := JogPositiveOn;
			MpAxis_X.JogNegative := JogNegativeOn;
		1:
			YAxisParameters.Jog.Velocity := ManualConfig.ChosenVel;
			MpAxis_Y.JogPositive := JogPositiveOn;
			MpAxis_Y.JogNegative := JogNegativeOn;
		2:
			ZAxisParameters.Jog.Velocity := ManualConfig.ChosenVel;
			MpAxis_Z.JogPositive := JogPositiveOn;
			MpAxis_Z.JogNegative := JogNegativeOn;
		  
	END_CASE;

END_ACTION
