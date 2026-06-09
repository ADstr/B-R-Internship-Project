<?xml version="1.0" encoding="utf-8"?>
<?AutomationStudio FileVersion="4.9"?>
<SwConfiguration CpuAddress="SL1" xmlns="http://br-automation.co.at/AS/SwConfiguration">
  <TaskClass Name="Cyclic#1" />
  <TaskClass Name="Cyclic#2" />
  <TaskClass Name="Cyclic#3" />
  <TaskClass Name="Cyclic#4">
    <Task Name="Program" Source="Program.prg" Memory="UserROM" Language="IEC" Debugging="true" />
  </TaskClass>
  <NcDataObjects>
    <NcDataObject Name="CncProg" Source="CNC.CncProg.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="a1" Source="CNC.Parts.a1.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="a2" Source="CNC.Parts.a2.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="ii" Source="CNC.Parts.ii.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="w" Source="CNC.Parts.w.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="r1" Source="CNC.Parts.r1.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="r2" Source="CNC.Parts.r2.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="y1" Source="CNC.Parts.y1.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="y2" Source="CNC.Parts.y2.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="Test" Source="CNC.Test.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="y3" Source="CNC.Parts.y3.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="jj" Source="CNC.Parts.jj.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="X" Source="CNC.Litery.X.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="WW" Source="CNC.Litery.WW.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="U" Source="CNC.Litery.U.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="R" Source="CNC.Litery.R.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="Start" Source="CNC.Start.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="Home" Source="CNC.Home.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="I" Source="CNC.Litery.I.dob" Memory="UserROM" Language="Cnc" />
    <NcDataObject Name="IWithDot" Source="CNC.Litery.IWithDot.dob" Memory="UserROM" Language="Cnc" />
  </NcDataObjects>
  <Libraries>
    <LibraryObject Name="McBase" Source="Libraries.McBase.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="McAxGroup" Source="Libraries.McAxGroup.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="McPathGen" Source="Libraries.McPathGen.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="McAxis" Source="Libraries.McAxis.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="McProgInt" Source="Libraries.McProgInt.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="McAcpAx" Source="Libraries.McAcpAx.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="MpCnc" Source="Libraries.MpCnc.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="MpBase" Source="Libraries.MpBase.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="CoTrace" Source="Libraries.CoTrace.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="AsZip" Source="Libraries.AsZip.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="FileIO" Source="Libraries.FileIO.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="runtime" Source="Libraries.runtime.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="MpAxis" Source="Libraries.MpAxis.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="MpAlarmX" Source="Libraries.MpAlarmX.lby" Memory="UserROM" Language="Binary" Debugging="true" />
    <LibraryObject Name="astime" Source="Libraries.astime.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="AsSafety" Source="Libraries.AsSafety.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="standard" Source="Libraries.standard.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="DataObj" Source="Libraries.DataObj.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="AsXml" Source="Libraries.AsXml.lby" Memory="UserROM" Language="binary" Debugging="true" />
    <LibraryObject Name="MpServer" Source="Libraries.MpServer.lby" Memory="UserROM" Language="Binary" Debugging="true" />
  </Libraries>
</SwConfiguration>