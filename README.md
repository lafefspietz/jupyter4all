# [jupyter4all](https://github.com/lafefspietz/jupyter4all)

FLOSS Jupyter installation for enterprise Windows systems.

The purpose of this project is to get every single person in your organization without exception to run Jupyter notebooks using only free software that can run on a typical Windows computer.

Run the [.bat](https://en.wikipedia.org/wiki/Batch_file) to install Jupyter then run it again to run the notebook. By default, Jupyter opens in your Windows user home folder (`C:\Users\<username>`).

To set a standard notebook directory, remove the `REM` in the line

```bat
REM SET "NOTEBOOK_DIR=C:\local-web-server\Apache\htdocs"
```
and change to correct folder.

## [jupyter.bat](jupyter.bat)


```shell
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
``` 

## [example.ipynb](example.ipynb)

## License

NIST-developed software is provided by NIST as a public service. You may use, copy and distribute copies of the software
in any medium, provided that you keep intact this entire notice. You may improve, modify and create derivative works of
the software or any portion of the software, and you may copy and distribute such modifications or works. Modified works
should carry a notice stating that you changed the software and should note the date and nature of any such change.
Please explicitly acknowledge the National Institute of Standards and Technology as the source of the software.

NIST-developed software is expressly provided "AS IS." NIST MAKES NO WARRANTY OF ANY KIND, EXPRESS, IMPLIED, IN FACT OR
ARISING BY OPERATION OF LAW, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTY OF MERCHANTABILITY, FITNESS FOR A
PARTICULAR PURPOSE, NON-INFRINGEMENT AND DATA ACCURACY. NIST NEITHER REPRESENTS NOR WARRANTS THAT THE OPERATION OF THE
SOFTWARE WILL BE UNINTERRUPTED OR ERROR-FREE, OR THAT ANY DEFECTS WILL BE CORRECTED. NIST DOES NOT WARRANT OR MAKE ANY
REPRESENTATIONS REGARDING THE USE OF THE SOFTWARE OR THE RESULTS THEREOF, INCLUDING BUT NOT LIMITED TO THE CORRECTNESS,
ACCURACY, RELIABILITY, OR USEFULNESS OF THE SOFTWARE.

You are solely responsible for determining the appropriateness of using and distributing the software and you assume all
risks associated with its use, including but not limited to the risks and costs of program errors, compliance with
applicable laws, damage to or loss of data, programs or equipment, and the unavailability or interruption of operation.
This software is not intended to be used in any situation where a failure could cause risk of injury or damage to
property. The software developed by NIST employees is not subject to copyright protection within the United States.