
ACTION EngraveLetter: 
	CASE ChosenLetter OF
										
			1:
				CncParameters.ProgramName := 'WW';
			2:
				CncParameters.ProgramName := 'R';
			3:
				CncParameters.ProgramName := 'I';
			4:
				CncParameters.ProgramName := 'U';
			5:
				CncParameters.ProgramName := 'X';
			6:
				CncParameters.ProgramName := 'IWithDot';
										
		END_CASE;
		MpCncFlex_0.MoveProgram := TRUE;
		Mode := ENGRAVING_LETTER;
			
		
END_ACTION
