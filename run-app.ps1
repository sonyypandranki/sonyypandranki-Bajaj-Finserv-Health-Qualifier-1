# BFH Solution - Run Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "BFH Solution - Building and Running" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Set Java 17
$javaHome = "C:\Users\SONY\AppData\Local\Programs\Eclipse Adoptium\jdk-17.0.11.9-hotspot"
$javaExe = "$javaHome\bin\java.exe"

Write-Host "Using Java 17 from: $javaHome" -ForegroundColor Green
& $javaExe -version
Write-Host ""

# Check if Maven exists, if not download it
$mavenHome = "C:\apache-maven-3.9.5"
$mvnCmd = "$mavenHome\bin\mvn.cmd"

if (-not (Test-Path $mvnCmd)) {
    Write-Host "Maven not found. Downloading Maven 3.9.5..." -ForegroundColor Yellow
    
    $mavenUrl = "https://archive.apache.org/dist/maven/maven-3/3.9.5/binaries/apache-maven-3.9.5-bin.zip"
    $zipPath = "$env:TEMP\maven.zip"
    
    try {
        Write-Host "Downloading..." -ForegroundColor Yellow
        Invoke-WebRequest -Uri $mavenUrl -OutFile $zipPath -UseBasicParsing
        Write-Host "Extracting..." -ForegroundColor Yellow
        Expand-Archive -Path $zipPath -DestinationPath "C:\" -Force
        Write-Host "Maven installed successfully!" -ForegroundColor Green
    } catch {
        Write-Host "ERROR: Failed to download Maven: $_" -ForegroundColor Red
        Write-Host "Please install Maven manually or use Eclipse IDE" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
}

# Set environment variables
$env:JAVA_HOME = $javaHome
$env:PATH = "$mavenHome\bin;$env:PATH"

Write-Host "Building project with Maven..." -ForegroundColor Cyan
& $mvnCmd clean package -q

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "ERROR: Build failed!" -ForegroundColor Red
    Write-Host "Please check the errors above." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Build successful!" -ForegroundColor Green
Write-Host ""
Write-Host "Running application..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

& $javaExe -jar target\bfh-solution.jar

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Execution completed!" -ForegroundColor Green
Write-Host "Check submission-result.txt for output" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Read-Host "Press Enter to exit"

