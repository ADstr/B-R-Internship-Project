
ACTION AlarmFB:
	FB_AlarmCore.MpLink			:= ADR(gAlarmXCore);
	FB_AlarmCore.Enable			:= TRUE;
	FB_AlarmCore();

END_ACTION
