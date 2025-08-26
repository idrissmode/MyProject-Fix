param (
    [string]$projectRoot = ".",
    [string]$backupDir = "hooks_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')",
    [string[]]$hookFolders = @("State", "Storage", "UI", "Performance"),
    [string]$logFile = "organize_hooks_log_$(Get-Date -Format 'yyyyMMdd').txt"
)

# Uncategorized folder
$uncategorizedFolder = "uncategorized"

# Important paths
$hooksPath = Join-Path $projectRoot "hooks"
$srcHooksPath = Join-Path $projectRoot "src\hooks"
$backupPath = Join-Path $projectRoot $backupDir

# 1. Backup hooks folder if exists
if (Test-Path $hooksPath) {
    Copy-Item -Path $hooksPath -Destination $backupPath -Recurse -Force
    "Backup created at $backupPath" | Out-File $logFile -Append
} else {
    # Create hooks folder if it does not exist
    New-Item -ItemType Directory -Path $hooksPath -Force | Out-Null
    "Created hooks directory: $hooksPath" | Out-File $logFile -Append
}

# 2. Create category folders inside hooks
foreach ($folder in $hookFolders + $uncategorizedFolder) {
    $folderPath = Join-Path $hooksPath $folder
    if (-not (Test-Path $folderPath)) {
        New-Item -ItemType Directory -Path $folderPath -Force | Out-Null
        "Created folder: $folderPath" | Out-File $logFile -Append
    }
}

# 3. Move files from src\hooks to their category
$hookFiles = Get-ChildItem -Path $srcHooksPath -File -ErrorAction SilentlyContinue

if (-not $hookFiles) {
    "No hook files found in $srcHooksPath" | Out-File $logFile -Append
} else {
    foreach ($file in $hookFiles) {
        $moved = $false

        # Try to categorize based on folder name
        foreach ($folder in $hookFolders) {
            if ($file.Name -like "$folder") {
                $destFolder = Join-Path $hooksPath $folder
                $destPath = Join-Path $destFolder $file.Name
                Move-Item -Path $file.FullName -Destination $destPath -Force -ErrorAction Stop
                "Moved: $($file.Name) -> $folder" | Out-File $logFile -Append
                $moved = $true
                break
            }
        }

        # If not categorized, move to uncategorized
        if (-not $moved) {
            $destFolder = Join-Path $hooksPath $uncategorizedFolder
            $destPath = Join-Path $destFolder $file.Name
            Move-Item -Path $file.FullName -Destination $destPath -Force -ErrorAction Stop
            "Moved to uncategorized: $($file.Name)" | Out-File $logFile -Append
        }
    }
}

# 4. Remove unwanted files (optional)
$unwantedFiles = @("hooks_list.txt", "use-debounce.ts", "use-abtest.ts")
foreach ($file in $unwantedFiles) {
    $filePath = Join-Path $srcHooksPath $file
    if (Test-Path $filePath) {
        Remove-Item $filePath -Force
        "Removed: $file" | Out-File $logFile -Append
    }
}

"Hooks organized successfully at $(Get-Date -Format 'u')" | Out-File $logFile -Append