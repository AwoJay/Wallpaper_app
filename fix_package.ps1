# PowerShell script to fix image_gallery_saver namespace issue
$packagePath = "$env:LOCALAPPDATA\Pub\Cache\hosted\pub.dev\image_gallery_saver-2.0.3\android\build.gradle"

if (Test-Path $packagePath) {
    Write-Host "Fixing namespace in image_gallery_saver package..."
    $content = Get-Content $packagePath -Raw
    
    # Check if namespace already exists
    if ($content -notmatch "namespace\s*=") {
        # Add namespace after android {
        $content = $content -replace '(android\s*\{)', "`$1`n    namespace = `"vn.cungphuot.gallery`""
        Set-Content -Path $packagePath -Value $content -NoNewline
        Write-Host "Namespace added successfully!"
    } else {
        Write-Host "Namespace already exists in the file."
    }
} else {
    Write-Host "Package not found at: $packagePath"
    Write-Host "Please run 'flutter pub get' first, then run this script again."
}

