@echo off
cd /d D:\dev\news-hub
if not exist web\.env.local (echo NEXT_PUBLIC_API_URL=http://127.0.0.1:8000>web\.env.local)
if not exist .venv\Scripts\python.exe (py -3 -m venv .venv)
call .venv\Scripts\activate.bat
if exist requirements.txt pip install -r requirements.txt
if exist requirements-dev.txt pip install -r requirements-dev.txt
start "Ingest | Python" powershell -NoExit -Command "Set-Location 'D:\dev\news-hub'; .\.venv\Scripts\Activate.ps1; python -m src.worker.main"
start "Web | Next.js" cmd /k "cd /d D:\dev\news-hub\web && npm ci && npm run dev"
