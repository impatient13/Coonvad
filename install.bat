@echo off
cd /d "%~dp0"
python -m pip install --upgrade customtkinter pillow pystray || (echo Python introuvable: https://www.python.org/downloads/ & pause & exit /b)
start "" pythonw coonvad.py
