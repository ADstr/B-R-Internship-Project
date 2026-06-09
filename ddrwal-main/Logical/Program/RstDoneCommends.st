
ACTION RstDoneCommends: 
	
	IF MpCncFlex_0.ErrorReset AND NOT MpCncFlex_0.Error THEN
		MpCncFlex_0.ErrorReset := FALSE;
	END_IF;	
	IF MpCncFlex_0.Update AND MpCncFlex_0.UpdateDone THEN
		MpCncFlex_0.Update := FALSE;
	END_IF;
	
END_ACTION
