@echo off
set PORT="%1"
set KILL="%2"

if %PORT% == "" (
	echo Port is required. Use -h flag to see some help.
	exit /b 1
)

if %PORT% == "-h" (
	echo peak-process ^<port-number^> ^[-k^|-kf^]
	echo Shows which process is running on the specified port.
	echo =========================================================
	echo -k: tries to kill the process.
	echo -kf: tries to force kill the process ^(use if -k doesnt work^)
	echo =========================================================
	exit /b 1
)

for /f "tokens=5" %%A in ('netstat -aon ^| findstr ":%PORT%" ^| findstr LISTENING') do (
	for /f "tokens=1-3 delims=," %%B in ('tasklist /fi "PID EQ %%A" /fo csv /nh') do (
        	echo Nome: %%~B  PID: %%~C

		if %KILL% == "-k" (
			taskkill /PID %%~C
			goto :end
		)
		if %KILL% == "-kf" (
			taskkill /PID %%~C /F
			goto :end
		)

		goto :end
	)
)

:end