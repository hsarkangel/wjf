@echo off
title WinJunkFix
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0WinJunkFix.ps1" %*
