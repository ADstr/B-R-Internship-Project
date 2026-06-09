
TYPE
	Axes : 	STRUCT 
		MpBasics : ARRAY[0..3]OF MpAxisBasic;
		Parameters : ARRAY[0..3]OF MpAxisBasicParType;
	END_STRUCT;
	CncStates : 
		(
		CNC_DISABLED := 0,
		CNC_POWER_UP := 1,
		CNC_ALARM := 2,
		CNC_HOME := 3,
		CNC_ACTIVE := 4
		);
	diManual : 	STRUCT 
		diPos : LREAL := 0;
		diVel : REAL := 0;
		ChosenPos : LREAL := 0;
		ChosenVel : REAL := 0;
		diAxis : USINT := 3;
		ChosenAxis : USINT := 3;
	END_STRUCT;
	ManualConfiguration : 	STRUCT 
		diPos : ARRAY[0..2]OF LREAL;
		ActPos : ARRAY[0..2]OF LREAL;
		IsNewPos : ARRAY[0..2]OF BOOL;
		diVel : ARRAY[0..2]OF REAL;
	END_STRUCT;
	Modes : 
		(
		INACTIVE := 0,
		AUTO_CONFIGURATION := 1,
		MEASURE_AUTO := 2,
		AUTO_PREPARE := 3,
		START_ENGRAVING := 4,
		ENGRAVING_LETTER := 5,
		STOP_AUTO := 6,
		STOP_MEASURE := 7,
		OBJECT_DISSAPEARED := 8,
		MANUAL_CONFIGURATION := 9,
		MANUAL_START := 10,
		PREPARE_JOG := 11,
		MANUAL_MOVING := 12,
		EMERGENCY := 13,
		JOGGING := 14
		);
END_TYPE
