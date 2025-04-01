@CALL ENV.BAT
"%SDK_PATH%\bin\shell" --transport_args=127.0.0.1:1234 push "\"%PRJ_ROOT%\bin\r25.prg\"" "0:/GARMIN/APPS/r25.prg"
"%SDK_PATH%\bin\shell" --transport_args=127.0.0.1:1234 push "\"%PRJ_ROOT%\bin\r25.prg.debug.xml\"" "0:/GARMIN/Debug/R25.PRG.DEBUG.XML"
