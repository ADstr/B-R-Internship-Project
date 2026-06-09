
ACTION ActualPoseAction: 
	CASE ManualConfig.ChosenAxis OF
		0:
			ActualPose := MpAxis_X.Position;
		1:
			ActualPose := MpAxis_Y.Position;
		2:
			ActualPose := MpAxis_Z.Position;

	END_CASE;
END_ACTION
