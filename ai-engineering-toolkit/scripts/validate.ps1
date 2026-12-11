param([string]$UserProfilePath = (Join-Path $HOME 'AppData\Roaming\Code\User'))
$repo = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
Write-Host "Repository: $repo"
git -C $repo status --short
foreach ($subdir in 'prompts','skills') {
  $path = Join-Path $UserProfilePath $subdir
  Write-Host "`n$path"
  if (Test-Path $path) { Get-ChildItem $path | Select-Object Name, LinkType, Target | Format-Table -AutoSize }
  else { Write-Warning "Missing: $path" }
}
