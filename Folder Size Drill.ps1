# This script will list the subfolders in the specified path along with their sizes, allowing you to isolate what’s causing the bloat.
# Note: if there are individual files within the path, those are not listed. You may see related errors in the console—these can be ignored.
# To use, change the placeholder path to the desired location. For example: "C:\Users\robertlewis\AppData\Local" or "C:\Windows\Temp"

$targetPath = "C:\Path\to\the\folder" # Change to the desired path 

# Get top-level folders and calculate sizes
Get-ChildItem -Path $targetPath -Directory | ForEach-Object {
    $folder = $_.FullName
    $size = (Get-ChildItem -Path $folder -Recurse -ErrorAction SilentlyContinue | 
             Measure-Object -Property Length -Sum).Sum
    [PSCustomObject]@{
        Folder = $_.Name
        SizeGB = '{0:N2}' -f ($size / 1GB)
    }
} | Sort-Object -Property SizeGB -Descending | Format-Table -AutoSize
