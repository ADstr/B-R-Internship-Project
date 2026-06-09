
PROGRAM _INIT
	
	AxesInitialisation;

	CncState := CNC_DISABLED;
	Mode := INACTIVE;

	
     
END_PROGRAM

PROGRAM _CYCLIC
	
	//Trigs initialisation
	RFTrigsInit;

	//Inicjalizacja osii i ich grupy
	AxesConfiguration;
	
	//Checking priorities
	CheckPriorities;

	diIsAuto := NOT diIsManual;
	//States  walkthrough
	
	CASE CncState OF
		CNC_DISABLED :
			CncReset;
			IF diPowerON THEN
				CncState := CNC_POWER_UP;
				CncAxes.Parameters[0].Velocity := X_MEASURE_VELOCITY;
			END_IF;
		CNC_POWER_UP :
			MpCncFlex_0.Power := TRUE;
			IF MpCncFlex_0.PowerOn THEN
				CncState := CNC_HOME;
			END_IF;
		CNC_HOME :
			MpCncFlex_0.Home := TRUE;
			IF MpCncFlex_0.IsHomed THEN
				CncState := CNC_ACTIVE;
			END_IF;
		CNC_ACTIVE:
			CASE Mode OF
				INACTIVE:
					ResetMoveAbsolute;
					IF diIsManual THEN
						Mode := MANUAL_CONFIGURATION;
					ELSE
						Mode := AUTO_CONFIGURATION;
					END_IF;
					
				AUTO_CONFIGURATION:
					AreHomed;
					IF areHomed THEN
						ResetMoveAbsolute;
						AutoConfig;
					ELSE
						IF diHome THEN
							diHome := FALSE;
							Homing;
						END_IF;
						Mode := INACTIVE;
					END_IF;
				
				MEASURE_AUTO:
					IF diStop THEN
						MpAxis_X.MoveVelocity := FALSE;
						Mode := STOP_MEASURE;			
					END_IF;
					
					MeasureObject;

				STOP_MEASURE:
					Stop;
					
				AUTO_PREPARE:
					IF MpAxis_X.InPosition THEN
						MpAxis_X.MoveAbsolute := FALSE;
						Mode := START_ENGRAVING;
					END_IF
					
				START_ENGRAVING:
					EngraveLetter;
							
				ENGRAVING_LETTER:
					IF diStop THEN
						MpCncFlex_0.Interrupt := TRUE;
						Mode := STOP_AUTO;
					ELSIF MpCncFlex_0.MoveDone THEN
					//	MpCncFlex_0.MoveProgram := FALSE;
						Homing;
						Mode := AUTO_CONFIGURATION;
					END_IF;
					
				STOP_AUTO:
					Stop;
					
				OBJECT_DISSAPEARED:
					ObjectDisappeared;
				
				EMERGENCY:
					diStartMode := FALSE;
					IF diConfirmEmergency THEN
						diConfirmEmergency := FALSE;
						MpCncFlex_0.Stop := FALSE;
						Mode := INACTIVE;
					END_IF;
					
				MANUAL_CONFIGURATION:
					CheckIfReady;
					
				MANUAL_START:
					PrepareMove;
					Mode := MANUAL_MOVING;
					
				MANUAL_MOVING:
					IsMoveDone;
					IF isMoveDone THEN
						CncAxes.MpBasics[3].MoveVelocity := FALSE;
						Mode := MANUAL_CONFIGURATION;
					END_IF;
					
				PREPARE_JOG:
					PrepareJog;
					Mode := JOGGING;
					
				JOGGING:
					CASE ManualConfig.ChosenAxis OF
						0:
				
							MpAxis_X.JogPositive := JogPositiveOn;
							MpAxis_X.JogNegative := JogNegativeOn;
						1:
						
							MpAxis_Y.JogPositive := JogPositiveOn;
							MpAxis_Y.JogNegative := JogNegativeOn;
						2:
		
							MpAxis_Z.JogPositive := JogPositiveOn;
							MpAxis_Z.JogNegative := JogNegativeOn;
		  
					END_CASE;
					ActualPoseAction;
					IF ABS(ManualConfig.ChosenPos - ActualPose)<1.0 THEN
						diJog := FALSE;
	  					Mode := MANUAL_CONFIGURATION;
					END_IF;

				    

			END_CASE;
			
			
		CNC_ALARM :
			CncReset;
			IF NOT MpCncFlex_0.Error THEN
				CncState := CNC_DISABLED;
			END_IF;
	END_CASE;
						
	//reset done commends
	RstDoneCommends;
	
	//MC_BR_GroupSetOverride_0(AxesGroup := , Enable := , Type := , Factor := );
END_PROGRAM

PROGRAM _EXIT
	(* Insert code here *)
	FB_AlarmCore.Enable			:= FALSE;
	FB_AlarmCore(); 
END_PROGRAM

