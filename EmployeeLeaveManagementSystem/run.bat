@echo off
if not exist out mkdir out
javac -d out src\elms\Main.java src\elms\model\*.java src\elms\interfaces\*.java src\elms\exceptions\*.java src\elms\storage\*.java src\elms\service\*.java src\elms\ui\*.java
if errorlevel 1 pause & exit /b 1
java -cp out elms.Main
pause
