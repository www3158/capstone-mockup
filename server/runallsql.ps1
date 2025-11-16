# .env 파일 경로 (스크립트 기준 상대경로)
$envPath = Join-Path $PSScriptRoot ".env"

# .env 파일을 읽어 환경변수로 설정 (주석/빈줄 무시)
Get-Content $envPath | ForEach-Object {
    if ($_ -match '^(.*?)=(.*)$' -and $matches[1] -notmatch '^#' -and $matches[1].Trim() -ne "") {
        $key = $matches[1].Trim()
        $value = $matches[2].Trim()
        [System.Environment]::SetEnvironmentVariable($key, $value, 'Process')
    }
}

# 환경변수 값을 변수에 할당
$user = [System.Environment]::GetEnvironmentVariable("DB_USER", "Process")
$password = [System.Environment]::GetEnvironmentVariable("DB_PASSWORD", "Process")
$database = [System.Environment]::GetEnvironmentVariable("DB_NAME", "Process")
$mysqlExe = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
$sqlFolder = Join-Path $PSScriptRoot "..\Dump20251109"

Write-Host "DB_USER: $user"
Write-Host "DB_PASSWORD: $password"
Write-Host "DB_NAME: $database"

Get-ChildItem -Path $sqlFolder -Filter *.sql | Sort-Object Name | ForEach-Object {
    Write-Host "실행 중: $($_.Name)"
    $sqlFile = $_.FullName
    $arguments = "-u $user -p$($password) $database"
    Start-Process -FilePath $mysqlExe -ArgumentList $arguments -RedirectStandardInput $sqlFile -NoNewWindow -Wait
}
