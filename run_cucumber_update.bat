@echo off
REM Change to the correct drive and directory
D:
cd D:\Projects\ec-core\runtime\build\win

REM Use the feature file passed as argument, or default to enrollment
SET FEATURE_FILE=%~1
IF "%FEATURE_FILE%"=="" SET FEATURE_FILE=C:/Users/santhosh.kyndryl/Desktop/test-bdd/src/test/resources/features/enrollment.feature

REM Run the Java command
"C:\Program Files (x86)\Java\jdk1.8.0_191\jdk1.8.0_191\bin\java.exe" ^
  -splash:splash.png ^
  -Djava.ext.dirs=.\jre\lib\ext;.\ext; ^
  -Djava.library.path=.\bin ^
  -Xshare:auto ^
  -Xverify:none ^
  -Xms64m ^
  -Xmx365m ^
  -XX:MaxHeapFreeRatio=5 ^
  -XX:MinHeapFreeRatio=5 ^
  -DimType=swing ^
  -Dfile.encoding=UTF-8 ^
  -Djavax.net.ssl.trustStoreType=WINDOWS-ROOT ^
  -XX:MaxDirectMemorySize=512M ^
  -Dorg.jetbrains.run.directory=C:\Users\santhosh.kyndryl\Desktop\test-bdd\src\test\resources\features ^
  -javaagent:"C:\Program Files\JetBrains\IntelliJ IDEA 2025.3.3\lib\idea_rt.jar=60500" ^
  -classpath "C:\Users\santhosh.kyndryl\Desktop\test-bdd\target\classes;C:\Users\santhosh.kyndryl\Desktop\test-bdd\target\test-classes;C:\Users\santhosh.kyndryl\Desktop\test-bdd\target\lib\*;D:\Projects\ec-core\runtime\build\win\lib\*" ^
  io.cucumber.core.cli.Main --plugin teamcity ^
  "%FEATURE_FILE%"
REM Add this at the end:
exit /b %ERRORLEVEL%