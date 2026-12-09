@echo off
REM SPDX-License-Identifier: NIST-Software
REM Licensed under the NIST Software License (see LICENSE file in repo root).

SET "INSTALLER_NAME=Miniforge3-Windows-x86_64.exe"
SET "DOWNLOAD_URL=https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Windows-x86_64.exe"
SET "INSTALL_DIR=%LOCALAPPDATA%\Miniforge3"

REM --- Set your starting Jupyter folder below ---
REM Default (user home folder):
SET "NOTEBOOK_DIR=%USERPROFILE%"
REM Example (custom folder - uncomment to use):
REM SET "NOTEBOOK_DIR=C:\local-web-server\Apache\htdocs"

IF NOT EXIST "%INSTALL_DIR%\Scripts\activate.bat" (
    echo Miniforge not found. Installing to %INSTALL_DIR%...

    echo Downloading Miniforge installer...
    curl -fL -o "%TEMP%\%INSTALLER_NAME%" "%DOWNLOAD_URL%"
    IF ERRORLEVEL 1 (
        echo ERROR: Download failed. Check network or proxy settings.
        pause
        exit /b 1
    )

    echo Running Miniforge installer...
    start /wait "" "%TEMP%\%INSTALLER_NAME%" /InstallationType=JustMe /RegisterPython=0 /S /D=%INSTALL_DIR%

    echo channels: >"%INSTALL_DIR%\.condarc"
    echo   - conda-forge >>"%INSTALL_DIR%\.condarc"
    echo custom_multichannels: >>"%INSTALL_DIR%\.condarc"
    echo   conda-forge: >>"%INSTALL_DIR%\.condarc"
    echo     - https://prefix.dev/conda-forge >>"%INSTALL_DIR%\.condarc"

    call "%INSTALL_DIR%\Scripts\activate.bat"
    call conda install -y pip
    call pip install numpy scipy jupyter scikit-rf pandas matplotlib hvplot panel seaborn

    IF EXIST "%TEMP%\%INSTALLER_NAME%" DEL "%TEMP%\%INSTALLER_NAME%"
) ELSE (
    call "%INSTALL_DIR%\Scripts\activate.bat"
)

cd /d "%NOTEBOOK_DIR%"
call jupyter notebook --notebook-dir="%NOTEBOOK_DIR%"
pause
