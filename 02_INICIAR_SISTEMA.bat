@echo off
title INICIADOR AUKA TERAPIA
color 0B

echo =================================================
echo   INICIANDO AUKA TERAPIA
echo   No cierre las ventanas negras que se abriran.
echo =================================================

:: 1. Iniciar Strapi (Backend) en una nueva ventana
echo Iniciando Servidor de Datos (Puerto 1337)...
start "Auka Backend (Strapi)" cmd /k "cd backend && npm run develop"

:: Esperar 10 segundos para darle tiempo a Strapi de arrancar
echo Esperando a que el motor arranque...
timeout /t 10 /nobreak >nul

:: 2. Iniciar Astro (Frontend) en una nueva ventana
echo Iniciando Vitrina Web (Puerto 4321)...
start "Auka Frontend (Astro)" cmd /k "cd frontend && npm run dev"

:: 3. Abrir el navegador automáticamente
echo Abriendo el sitio web...
timeout /t 5 /nobreak >nul
start http://localhost:4321

exit