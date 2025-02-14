@echo off

:: Check if the required arguments are provided
if "%~1"=="" (
    echo Usage: git_setup.bat "commit_message" "remote_repo_url"
    exit /b 1
)
if "%~2"=="" (
    echo Usage: git_setup.bat "commit_message" "remote_repo_url"
    exit /b 1
)

:: Assign arguments to variables
set "COMMIT_MESSAGE=%~1"
set "REMOTE_URL=%~2"

:: Initialize Git repository
git init

:: Add all changes
git add -A

:: Commit with the provided message
git commit -am "%COMMIT_MESSAGE%"

:: Set the branch to main
git branch -M main

:: Check if the remote origin already exists
git remote | find "origin" >nul
if %errorlevel%==0 (
    git remote remove origin
)

:: Add the remote URL
git remote add origin "%REMOTE_URL%"

:: Push to the remote repository
git push -u origin main