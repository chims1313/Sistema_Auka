@echo off
title INSTALADOR DE SISTEMA AUKA TERAPIA
color 0A

echo =================================================
echo   INSTALANDO DEPENDENCIAS DEL SISTEMA (1/2)
echo   Por favor, espere. Esto puede tardar unos minutos.
echo =================================================

echo.
echo [1/2] Instalando Backend (Strapi)...
cd backend
call npm install
echo Backend listo.

echo.
echo [2/2] Instalando Frontend (Astro)...
cd ..
cd frontend
call npm install
echo Frontend listo.

echo.
echo =================================================
echo   INSTALACION COMPLETADA EXITOSAMENTE
echo   Ya puede ejecutar el archivo '02_INICIAR_SISTEMA.bat'
echo =================================================
pause