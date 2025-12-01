@echo off
echo ========================================
echo BFH Solution - Building and Running
echo ========================================
echo.

REM Set Java 17 path (with quotes for spaces)
set "JAVA_HOME=C:\Users\SONY\AppData\Local\Programs\Eclipse Adoptium\jdk-17.0.11.9-hotspot"
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo Checking Java version...
"%JAVA_HOME%\bin\java.exe" -version
echo.

REM Check if Maven exists
where mvn >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Maven not found. Downloading Maven...
    echo.
    
    REM Create temp directory
    if not exist "%TEMP%\maven-download" mkdir "%TEMP%\maven-download"
    
    REM Download Maven
    echo Downloading Maven 3.9.6...
    powershell -Command "$ProgressPreference = 'SilentlyContinue'; Invoke-WebRequest -Uri 'https://dlcdn.apache.org/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.zip' -OutFile '%TEMP%\maven-download\maven.zip'"
    
    if not exist "%TEMP%\maven-download\maven.zip" (
        echo ERROR: Failed to download Maven
        echo Please install Maven manually or use Eclipse IDE
        pause
        exit /b 1
    )
    
    REM Extract Maven
    echo Extracting Maven...
    powershell -Command "Expand-Archive -Path '%TEMP%\maven-download\maven.zip' -DestinationPath '%TEMP%\maven-download' -Force"
    
    REM Set Maven path
    set "MAVEN_HOME=%TEMP%\maven-download\apache-maven-3.9.6"
    set "PATH=%MAVEN_HOME%\bin;%PATH%"
    
    echo Maven extracted successfully!
    echo.
)

echo Building project with Maven...
call mvn clean package -q
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Build failed!
    echo Please check the errors above.
    pause
    exit /b 1
)

echo.
echo Build successful!
echo.
echo Running application...
echo ========================================
echo.

"%JAVA_HOME%\bin\java.exe" -jar target\bfh-solution.jar

echo.
echo ========================================
echo Execution completed!
echo Check submission-result.txt for output
echo ========================================
pause
