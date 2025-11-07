@echo off
echo Starting .NET Framework Web API on port 5522...

REM Build the project
"C:\Program Files\Microsoft Visual Studio\2022\BuildTools\MSBuild\Current\Bin\MSBuild.exe" DotNetFrameworkApi.csproj /p:Configuration=Release

REM Start IIS Express
"C:\Program Files (x86)\IIS Express\iisexpress.exe" /path:"%CD%" /port:5522