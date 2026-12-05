@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM ────────────────────────────────────────────────
REM  Script .bat : génère une page HTML par dossier
REM  + une page d'index principale
REM ────────────────────────────────────────────────

REM — Extensions à reconnaître
set "EXT_IMG=jpg jpeg png gif webp bmp jfif svg"
set "EXT_SONG=mp3 wav flac m4a ogg aac wma"
set "EXT_VIDEO=mp4 avi mov mkv webm m4v mpg mpeg wmv"

REM — Créer index.html vide en UTF-8 
set "INDEX=index.html"
powershell -NoProfile -Command "Set-Content -Path '%INDEX%' -Value '' -Encoding UTF8" >nul 2>&1

REM — En-tête index.html
>>"%INDEX%" echo ^<!DOCTYPE html^>
>>"%INDEX%" echo ^<html lang="fr"^>
>>"%INDEX%" echo ^<head^>
>>"%INDEX%" echo   ^<title^>Le site de Pascal Delfosse - Inventaire des tiroirs^</title^>
>>"%INDEX%" echo   ^<meta http-equiv="Content-Type" content="text/html; charset=utf-8"^>
>>"%INDEX%" echo   ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
>>"%INDEX%" echo   ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.png" type="image/png"^>
>>"%INDEX%" echo   ^<link rel="stylesheet" type="text/css" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/style.css"^>
>>"%INDEX%" echo   ^<link rel="stylesheet" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/basedusite.css"^>
>>"%INDEX%" echo   ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/script.js"^>^</script^>
>>"%INDEX%" echo   ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/menu.js" defer^>^</script^>
>>"%INDEX%" echo ^</head^>
>>"%INDEX%" echo ^<body^>
>>"%INDEX%" echo   ^<nav class="social-menu"^>
>>"%INDEX%" echo     ^<ul^>
>>"%INDEX%" echo       ^<li^>^<a href="https://fr.pinterest.com/pascal509/mes-tableaux-tous-genre/" target="_blank"^>Pinterest^</a^>^</li^>
>>"%INDEX%" echo       ^<li^>^<a href="https://www.flickr.com/photos/delfossepascal" target="_blank"^>Flickr^</a^>^</li^>
>>"%INDEX%" echo       ^<li^>^<a href="https://www.tumblr.com/lestoilesdepascal" target="_blank"^>Tumblr^</a^>^</li^>
>>"%INDEX%" echo       ^<li^>^<a href="https://x.com/PascalDelfossee" target="_blank"^>X^</a^>^</li^>
>>"%INDEX%" echo       ^<li^>^<a href="https://www.tiktok.com/@delfossepascal" target="_blank"^>TikTok^</a^>^</li^>
>>"%INDEX%" echo       ^<li^>^<a href="https://www.youtube.com/c/DelfossePascal" target="_blank"^>YouTube^</a^>^</li^>
>>"%INDEX%" echo     ^</ul^>
>>"%INDEX%" echo   ^</nav^>
>>"%INDEX%" echo   ^<header^>^</header^>
>>"%INDEX%" echo   ^<meta charset="UTF-8"^>
>>"%INDEX%" echo   ^<style^>
>>"%INDEX%" echo     body { font-family: Arial, sans-serif; background:#fefefe; text-align:center; }
>>"%INDEX%" echo     h1 { color:#333; }
>>"%INDEX%" echo     ul { list-style:none; padding:0; }
>>"%INDEX%" echo     li { margin:6px 0; }
>>"%INDEX%" echo     a { text-decoration:none; color:#0066cc; font-weight:bold; }
>>"%INDEX%" echo     a:hover { color:#004499; }
>>"%INDEX%" echo   ^</style^>
>>"%INDEX%" echo ^</head^>
>>"%INDEX%" echo ^<body^>
>>"%INDEX%" echo   ^<main^>
>>"%INDEX%" echo   ^<h1^>Inventaire principal des tiroirs</h1^>
>>"%INDEX%" echo   ^<ul^>

REM — Parcours de tous les dossiers de la racine
for /D %%D in (*) do (
  call :CreatePage "%%~nxD"
  >>"%INDEX%" echo     ^<li^>^<a href="%%~nxD.html"^>%%~nxD^</a^>^</li^>
)

>>"%INDEX%" echo   ^</ul^>
>>"%INDEX%" echo   ^</main^>
>>"%INDEX%" echo   ^<hr /^>
>>"%INDEX%" echo   ^<p style="color:#777;font-style:italic"^>Page d'index générée automatiquement^</p^>
>>"%INDEX%" echo ^</body^>
>>"%INDEX%" echo ^</html^>

echo.
echo ───────────────────────────────────────────
echo  Fini ! Pages HTML créées + index.html
echo ───────────────────────────────────────────
echo.
goto :eof


REM ───────────────────────────────────────────
REM  Sous-routine : CreatePage
REM ───────────────────────────────────────────
:CreatePage
set "DN=%~1"
set "OUTFILE=%DN%.html"

REM Créer fichier HTML vide en UTF-8
powershell -NoProfile -Command "Set-Content -Path '%OUTFILE%' -Value '' -Encoding UTF8" >nul 2>&1

REM En-tête HTML personnalisé pour chaque page
>>"%OUTFILE%" echo ^<!DOCTYPE html^>
>>"%OUTFILE%" echo ^<html lang="fr"^>
>>"%OUTFILE%" echo ^<head^>
>>"%OUTFILE%" echo   ^<title^>Le site de Pascal Delfosse - Artiste Contemporain^</title^>
>>"%OUTFILE%" echo   ^<meta http-equiv="Content-Type" content="text/html; charset=utf-8"^>
>>"%OUTFILE%" echo   ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
>>"%OUTFILE%" echo   ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.png" type="image/png"^>
>>"%OUTFILE%" echo   ^<link rel="stylesheet" type="text/css" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/style.css"^>
>>"%OUTFILE%" echo   ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/script.js">^</script^>
>>"%OUTFILE%" echo ^</head^>
>>"%OUTFILE%" echo ^<body^>
>>"%OUTFILE%" echo   ^<nav class="social-menu"^>
>>"%OUTFILE%" echo     ^<ul^>
>>"%OUTFILE%" echo       ^<li^>^<a href="https://fr.pinterest.com/pascal509/mes-tableaux-tous-genre/" target="_blank"^>Pinterest^</a^>^</li^>
>>"%OUTFILE%" echo       ^<li^>^<a href="https://www.flickr.com/photos/delfossepascal" target="_blank"^>Flickr^</a^>^</li^>
>>"%OUTFILE%" echo       ^<li^>^<a href="https://www.tumblr.com/lestoilesdepascal" target="_blank"^>Tumblr^</a^>^</li^>
>>"%OUTFILE%" echo       ^<li^>^<a href="https://x.com/PascalDelfossee" target="_blank"^>X^</a^>^</li^>
>>"%OUTFILE%" echo       ^<li^>^<a href="https://www.tiktok.com/@delfossepascal" target="_blank"^>TikTok^</a^>^</li^>
>>"%OUTFILE%" echo       ^<li^>^<a href="https://www.youtube.com/c/DelfossePascal" target="_blank"^>YouTube^</a^>^</li^>
>>"%OUTFILE%" echo     ^</ul^>
>>"%OUTFILE%" echo   ^</nav^>
>>"%OUTFILE%" echo   ^<meta charset="UTF-8"^>
>>"%OUTFILE%" echo   ^<style^>
>>"%OUTFILE%" echo     body { font-family: Arial, sans-serif; background:#fefefe; text-align:center; }
>>"%OUTFILE%" echo     h1 { color:#444; }
>>"%OUTFILE%" echo     .gallery { display:flex; flex-wrap:wrap; gap:12px; justify-content:center; }
>>"%OUTFILE%" echo     .gallery img {
>>"%OUTFILE%" echo       max-width:200px;
>>"%OUTFILE%" echo       max-height:200px;
>>"%OUTFILE%" echo       border-radius:12px;
>>"%OUTFILE%" echo       box-shadow:0 2px 6px rgba(0,0,0,0.15);
>>"%OUTFILE%" echo       transition: transform 0.3s ease, box-shadow 0.3s ease;
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .gallery img:hover {
>>"%OUTFILE%" echo       transform: scale(1.08);
>>"%OUTFILE%" echo       box-shadow:0 6px 18px rgba(0,0,0,0.3);
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .back-btn {
>>"%OUTFILE%" echo       display:inline-block;
>>"%OUTFILE%" echo       margin:15px auto;
>>"%OUTFILE%" echo       padding:10px 20px;
>>"%OUTFILE%" echo       background:#0066cc;
>>"%OUTFILE%" echo       color:#fff;
>>"%OUTFILE%" echo       border-radius:25px;
>>"%OUTFILE%" echo       text-decoration:none;
>>"%OUTFILE%" echo       font-weight:bold;
>>"%OUTFILE%" echo       box-shadow:0 3px 6px rgba(0,0,0,0.2);
>>"%OUTFILE%" echo       transition: background 0.3s ease, transform 0.2s ease;
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .back-btn:hover {
>>"%OUTFILE%" echo       background:#004499;
>>"%OUTFILE%" echo       transform:scale(1.05);
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo   ^</style^>
>>"%OUTFILE%" echo ^</head^>
>>"%OUTFILE%" echo ^<body^>
>>"%OUTFILE%" echo   ^<main^>
>>"%OUTFILE%" echo   ^<h1^>Inventaire du dossier « %DN% »^</h1^>
>>"%OUTFILE%" echo   ^<p^>^<a href="index.html" class="back-btn"^>⬅ Retour à l’index^</a^>^</p^>

call :WriteCategory "Images"   "%DN%" "%EXT_IMG%"   "%OUTFILE%"
call :WriteCategory "Chansons" "%DN%" "%EXT_SONG%"  "%OUTFILE%"
call :WriteCategory "Vidéos"   "%DN%" "%EXT_VIDEO%" "%OUTFILE%"

>>"%OUTFILE%" echo   ^<p^>^<a href="index.html" class="back-btn"^>⬅ Retour à l’index^</a^>^</p^>
>>"%OUTFILE%" echo   ^</main^>
>>"%OUTFILE%" echo   ^<hr /^>
>>"%OUTFILE%" echo ^</body^>
>>"%OUTFILE%" echo ^</html^>

echo Page générée : %OUTFILE%
goto :eof


REM ───────────────────────────────────────────
REM  Sous-routine : WriteCategory
REM ───────────────────────────────────────────
:WriteCategory
setlocal EnableDelayedExpansion
set "CAT=%~1"
set "DIR=%~2"
set "EXT=%~3"
set "OUT=%~4"
set "FOUND=0"

REM Vérifie s’il existe au moins un fichier correspondant dans le dossier ou sous-dossiers
for %%E in (%EXT%) do (
  for /R "%DIR%" %%F in (*.%%E) do (
    if exist "%%~fF" set "FOUND=1"
  )
)

if "!FOUND!"=="0" (
  endlocal & goto :eof
)

>>"%OUT%" echo   ^<h3^>%CAT%^</h3^>

if /I "%CAT%"=="Images" (
  >>"%OUT%" echo   ^<div class="gallery"^>
) else (
  >>"%OUT%" echo   ^<ul^>
)

REM Boucle récursive pour lister fichiers
for %%E in (%EXT%) do (
  for /R "%DIR%" %%F in (*.%%E) do (
    if exist "%%~fF" (
      set "REL=%%~fF"
      set "REL=!REL:%cd%\=!"
      set "REL=!REL:\=/%!"
      if "!REL:~0,1!"=="/" set "REL=!REL:~1!"
      
      if /I "%CAT%"=="Images" (
        >>"%OUT%" echo     ^<img src="!REL!" alt="%%~nxF"^>
      ) else (
        >>"%OUT%" echo     ^<li^>^<a href="!REL!" target="_blank"^>%%~nxF^</a^>^</li^>
      )
    )
  )
)

if /I "%CAT%"=="Images" (
  >>"%OUT%" echo   ^</div^>
) else (
  >>"%OUT%" echo   ^</ul^>
)

endlocal & goto :eof
