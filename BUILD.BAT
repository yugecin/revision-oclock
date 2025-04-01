@CALL ENV.BAT
java -Xms1g -Dfile.encoding=UTF-8 -jar "%SDK_PATH%\bin\monkeybrains.jar" -o "bin\r25.prg" -f "%PRJ_ROOT%\monkey.jungle" -y "%KEY_PATH%" -d fenix6spro_sim -w
