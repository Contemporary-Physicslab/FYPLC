@echo off
cd /d "%~dp0"


pixi run jupyter lab
pixi run myst start
pause