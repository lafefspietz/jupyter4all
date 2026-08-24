@echo off
REM --- Define variables ---
SET "INSTALLER_NAME=Miniforge3-Windows-x86_64.exe"
REM Download link can be found on the official [Miniforge GitHub page](https://github.com/conda-forge/miniforge/blob/main/README.md)
SET "DOWNLOAD_URL=https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Windows-x86_64.exe%"
SET "INSTALL_DIR=%LOCALAPPDATA%\\Miniforge3"
:: Create the installation directory
IF NOT EXIST "%INSTALL_DIR%" (
    MKDIR "%INSTALL_DIR%"
    echo Folder created: %INSTALL_DIR%
) ELSE (
    echo Folder already exists: %INSTALL_DIR%
)

REM --- Download the installer (requires curl or wget to be available in PATH) ---
echo Downloading Miniforge installer...
curl -L -O %DOWNLOAD_URL%

REM --- Run the installer silently ---
echo Running Miniforge installer...
REM The /S flag is for silent installation.
REM /InstallationType=JustMe installs for the current user only.
REM /RegisterPython=0 prevents automatic registration as the system's default Python.
REM /D=%INSTALL_DIR% specifies the installation directory.
start /wait "" %INSTALLER_NAME% /InstallationType=JustMe /RegisterPython=0 /S /D=%INSTALL_DIR%
@echo off
echo channels: >"%INSTALL_DIR%\\.condarc"
echo   - conda-forge >> "%INSTALL_DIR%.condarc"
echo custom_multichannels: >> "%INSTALL_DIR%.condarc"
echo   conda-forge: >> "%INSTALL_DIR%.condarc"
echo     - https://prefix.dev/conda-forge >> "%INSTALL_DIR%.condarc"
call "%INSTALL_DIR%\\Scripts\\activate.bat"
call conda install pip 
call pip install numpy scipy jupyter scikit-rf pandas matplotlib hvplot panel seaborn
call jupyter notebook

pause