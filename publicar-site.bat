@echo off
title Guilherme Villete - Publicar site pessoal
cd /d "%~dp0"

rem Publica esta pasta em https://guilhermevillete.github.io/
set REPO=https://github.com/GuilhermeVillete/guilhermevillete.github.io.git

where git >nul 2>nul
if errorlevel 1 (
  echo Git nao encontrado. Instale em https://git-scm.com e rode de novo.
  pause
  exit /b 1
)

if not exist ".git" (
  git init -b main
  git remote add origin %REPO%
  git fetch origin main
  git reset -q origin/main
)
git config user.name >nul 2>nul || git config user.name "GuilhermeVillete"
git config user.email >nul 2>nul || git config user.email "GuilhermeVillete@users.noreply.github.com"

git pull -q --no-rebase origin main 2>nul
git add index.html img curriculo-guilherme-villete.pdf publicar-site.bat
git commit -m "Atualiza site pessoal" >nul 2>nul
git push -u origin main
if errorlevel 1 (
  echo.
  echo Nao consegui enviar. Confira se voce esta logado no GitHub - pode abrir uma janela pedindo login.
  pause
  exit /b 1
)
echo.
echo Pronto! Em 1 a 2 minutos o site atualiza em:
echo https://guilhermevillete.github.io/
start "" "https://guilhermevillete.github.io/"
pause
