
ACTION IsMoveDone: 
	CASE ManualConfig.ChosenAxis OF
		0:
			isMoveDone := MpAxis_X.MoveDone;
		1:
			isMoveDone := MpAxis_Y.MoveDone;
		2:
			isMoveDone := MpAxis_Z.MoveDone;

	END_CASE;
END_ACTION
