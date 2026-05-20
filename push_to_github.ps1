# Premium Git Push Automation Script for AI Interview System
# Created by Antigravity AI Coding Assistant

# Enable UTF-8 Output
$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Restore standard Windows and Git paths to the local environment PATH
$env:PATH = "C:\Windows\System32;C:\Windows;C:\Windows\System32\Wbem;C:\Windows\System32\WindowsPowerShell\v1.0\;C:\Program Files\Git\cmd;C:\Program Files (x86)\Git\cmd;C:\Users\SUJAL\AppData\Local\Programs\Git\cmd;" + $env:PATH

Clear-Host
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "🚀 AI Interview System - Git Push Automation" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host ""

# Check if Git is installed
$gitCheck = Get-Command git -ErrorAction SilentlyContinue
if (-not $gitCheck) {
    Write-Host "[ERROR] Git is not installed or not in your system PATH." -ForegroundColor Red
    Write-Host "Please install Git and try again." -ForegroundColor Yellow
    Read-Host "Press Enter to exit..."
    Exit 1
}

# Git Profile Configuration Helper
Write-Host "==========================================================" -ForegroundColor Yellow
Write-Host "⚙️ GIT PROFILE CONFIGURATION HELPER" -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Yellow
Write-Host "Would you like to configure your Git account identity and clear old cached logins?"
Write-Host "[1] Yes, configure profile and clear old credentials (Recommended)"
Write-Host "[2] No, skip and proceed to repository setup"
$configChoice = Read-Host "Enter choice (1 or 2) [Default: 1]"

if ($configChoice -ne "2") {
    Write-Host ""
    Write-Host "[INFO] Configuring Git identity for 'Sujal-suryawanshi'..." -ForegroundColor Cyan
    git config --global user.name "Sujal-suryawanshi"
    git config --local user.name "Sujal-suryawanshi"
    
    $email = Read-Host "Enter your GitHub email address (e.g. sujal@example.com)"
    if ($email.Trim() -ne "") {
        git config --global user.email "$email"
        git config --local user.email "$email"
        Write-Host "[SUCCESS] Identity and email configured successfully!" -ForegroundColor Green
    } else {
        Write-Host "[WARNING] Email was skipped. Identity configured without email update." -ForegroundColor Yellow
    }

    Write-Host ""
    Write-Host "[INFO] Clearing cached Windows Credential Manager logins for GitHub..." -ForegroundColor Yellow
    # Delete generic and standard credential targets for GitHub
    cmdkey /delete:LegacyGeneric:target=git:https://github.com 2>$null
    cmdkey /delete:git:https://github.com 2>$null
    Write-Host "[SUCCESS] Cached credentials flushed! Git will now prompt you for a fresh login when pushing." -ForegroundColor Green
    Write-Host ""
}

# User preferences for complete re-initialization
Write-Host "[INFO] Preparing to re-initialize the repository..."
Write-Host ""
Write-Host "Please choose an option for re-initialization:"
Write-Host "[1] Clean Re-initialize (Delete existing local git history and start fresh)"
Write-Host "[2] Standard Re-initialize (Keep current local history, just update files and remotes)"
$choice = Read-Host "Enter choice (1 or 2) [Default: 2]"

if ($choice -eq "1") {
    Write-Host ""
    Write-Host "[WARNING] You chose Clean Re-initialize. This will delete the local .git folder." -ForegroundColor Yellow
    $confirm = Read-Host "Are you sure you want to proceed? (Y/N)"
    if ($confirm -eq "Y" -or $confirm -eq "y") {
        Write-Host "[INFO] Deleting existing .git folder..." -ForegroundColor Yellow
        if (Test-Path .git) {
            Remove-Item -Recurse -Force .git
        }
        Write-Host "[SUCCESS] Deleted old local git history." -ForegroundColor Green
    } else {
        Write-Host "[INFO] Falling back to Standard Re-initialize."
    }
}

Write-Host ""
Write-Host "[INFO] Initializing Git repository..."
git init
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Failed to initialize git." -ForegroundColor Red
    Read-Host "Press Enter to exit..."
    Exit 1
}

# Set remote URL selection to handle credential conflicts
Write-Host "[INFO] We detected potential GitHub credential conflicts."
Write-Host "Would you like to specify 'Sujal-suryawanshi' explicitly in the Git URL?"
Write-Host "This forces GitHub Credential Manager to prompt you to log in as your account,"
Write-Host "completely bypassing any cached credentials (like Tanvikate6220)."
Write-Host ""
Write-Host "[1] Yes, use explicit login URL: https://Sujal-suryawanshi@github.com/... (Recommended)"
Write-Host "[2] No, use standard URL: https://github.com/..."
$urlChoice = Read-Host "Enter choice (1 or 2) [Default: 1]"

if ($urlChoice -eq "2") {
    $remoteUrl = "https://github.com/Sujal-suryawanshi/Ai-Interview-System.git"
} else {
    $remoteUrl = "https://Sujal-suryawanshi@github.com/Sujal-suryawanshi/Ai-Interview-System.git"
}

Write-Host ""
Write-Host "[INFO] Configuring remote origin to: $remoteUrl"

# Check if origin remote already exists
$originExists = git remote | Select-String "^origin$"
if ($originExists) {
    Write-Host "[INFO] Remote 'origin' already exists. Updating its URL..."
    git remote set-url origin $remoteUrl
} else {
    Write-Host "[INFO] Adding remote 'origin'..."
    git remote add origin $remoteUrl
}

# Staging files
Write-Host ""
Write-Host "[INFO] Staging all files (respecting .gitignore)..."
git add .
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Failed to stage files." -ForegroundColor Red
    Read-Host "Press Enter to exit..."
    Exit 1
}

# Commit files
Write-Host ""
Write-Host "[INFO] Creating commit..."
git commit -m "Initial commit of AI Interview System"
if ($LASTEXITCODE -ne 0) {
    Write-Host "[WARNING] No new changes to commit or commit failed." -ForegroundColor Yellow
}

# Rename branch to main
Write-Host ""
Write-Host "[INFO] Renaming default branch to 'main'..."
git branch -M main

# Push to remote
Write-Host ""
Write-Host "==========================================================" -ForegroundColor Yellow
Write-Host "⚠️ PUSHING TO GITHUB" -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Yellow
Write-Host "[INFO] If this is a fresh/re-initialized repository, you may need to force-push"
Write-Host "       if there are conflicting files already on GitHub."
Write-Host ""
Write-Host "Choose push method:"
Write-Host "[1] Standard Push (Safe - will fail if remote has commits you don't have)"
Write-Host "[2] Force Push (Will overwrite remote history with your current local files)"
$pushChoice = Read-Host "Enter push choice (1 or 2) [Default: 1]"

if ($pushChoice -eq "2") {
    Write-Host "[INFO] Force-pushing to main branch..." -ForegroundColor Yellow
    git push -u origin main --force
} else {
    Write-Host "[INFO] Pushing to main branch..."
    git push -u origin main
}

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "[ERROR] Push failed." -ForegroundColor Red
    Write-Host "[TIP] If the remote repository has commits not present locally, try choosing option 2 (Force Push) to override it." -ForegroundColor Yellow
    Read-Host "Press Enter to exit..."
    Exit 1
}

Write-Host ""
Write-Host "==========================================================" -ForegroundColor Green
Write-Host "🎉 SUCCESS! Code successfully pushed to main branch." -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Green
Write-Host "You can view your repository at: $remoteUrl"
Write-Host ""
Read-Host "Press Enter to exit..."
