@echo off
cd /d %~dp0
echo Запуск Flutter приложения на эмуляторе...
flutter run -d emulator-5554
pause
