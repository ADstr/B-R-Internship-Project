
ACTION RFTrigsInit: 
	rSensor.CLK := diSensor;
	fSensor.CLK := diSensor;
	outRSensor  := rSensor.Q;
	outFSensor  := fSensor.Q;
	rSensor();
	fSensor();
END_ACTION
