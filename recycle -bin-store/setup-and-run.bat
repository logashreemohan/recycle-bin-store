@echo off
echo ========================================
echo  Recycle Bin Sorter - Setup and Run
echo ========================================
echo.

REM Check if Java is installed
echo [1/4] Checking Java installation...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install JDK 8 or higher from https://www.oracle.com/java/technologies/downloads/
    pause
    exit /b 1
)
echo Java is installed. OK!
echo.

REM Download servlet-api.jar if not exists
echo [2/4] Checking Servlet API...
if not exist "lib\servlet-api.jar" (
    echo Servlet API not found. You need to either:
    echo 1. Install Apache Tomcat and set CATALINA_HOME environment variable
    echo 2. Or download servlet-api.jar to lib\ folder
    echo.
    echo For now, creating lib folder...
    mkdir lib 2>nul
    echo.
    echo Please download servlet-api.jar from:
    echo https://repo1.maven.org/maven2/javax/servlet/javax.servlet-api/4.0.1/javax.servlet-api-4.0.1.jar
    echo.
    echo Save it to: %cd%\lib\servlet-api.jar
    echo Then run this script again.
    pause
    exit /b 1
) else (
    echo Servlet API found. OK!
)
echo.

REM Compile Java files
echo [3/4] Compiling Java source files...
if not exist "WebContent\WEB-INF\classes" mkdir "WebContent\WEB-INF\classes"
javac -cp "lib\servlet-api.jar" -d "WebContent\WEB-INF\classes" "src\com\recycle\servlet\Item.java" "src\com\recycle\servlet\SorterServlet.java"
if %errorlevel% neq 0 (
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)
echo Compilation successful!
echo.

REM Deploy to Tomcat
echo [4/4] Deployment instructions...
echo.
echo Compilation complete! To run the application:
echo.
echo Option 1 - Using Apache Tomcat:
echo   1. Install Apache Tomcat 9.x from https://tomcat.apache.org/
echo   2. Copy this entire folder to TOMCAT_HOME\webapps\
echo   3. Start Tomcat: TOMCAT_HOME\bin\startup.bat
echo   4. Access: http://localhost:8080/recycle-bin-store/SorterServlet
echo.
echo Option 2 - Using Eclipse IDE:
echo   1. Import as "Dynamic Web Project"
echo   2. Configure Tomcat server in Eclipse
echo   3. Run on Server
echo.
echo ========================================
pause
