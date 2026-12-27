@echo off
rem 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
setlocal
pushd "%~dp0"
"..\deps\ue4ss\Mods\SignalDesk\runtime\python.exe" build.py
if errorlevel 1 pause
popd
