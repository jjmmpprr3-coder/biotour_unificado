@echo off
REM BioTour unificado: inicia el servidor en http://127.0.0.1:8000
cd /d "%~dp0"
call venv\Scripts\activate
python manage.py migrate
start "" http://127.0.0.1:8000
python manage.py runserver
pause
