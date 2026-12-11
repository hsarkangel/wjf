@echo off
title Windows Junk Remover
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0JunkRemover.ps1" %*
