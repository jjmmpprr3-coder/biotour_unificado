@echo off
REM BioTour unificado: instala el entorno la primera vez.
cd /d "%~dp0"
if not exist venv (python -m venv venv)
call venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt
if not exist .env (copy .env.example .env >nul & echo Se creo el archivo .env: completalo antes de iniciar.)
echo.
echo Listo. Completa el archivo .env y luego ejecuta iniciar.bat
pause
