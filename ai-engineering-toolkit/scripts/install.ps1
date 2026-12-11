[CmdletBinding(SupportsShouldProcess=$true)]
param(
  [string]$UserProfilePath = (Join-Path $HOME 'AppData\Roaming\Code\User'),
  [switch]$CopyInsteadOfLink
)
$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$targets = @(
  @{ Source = (Join-Path $repo 'agents'); Destination = (Join-Path $UserProfilePath 'prompts'); Pattern = '*.agent.md' },
  @{ Source = (Join-Path $repo 'skills'); Destination = (Join-Path $UserProfilePath 'skills'); Pattern = '*' }
)
foreach ($entry in $targets) {
  New-Item -ItemType Directory -Force -Path $entry.Destination | Out-Null
  Get-ChildItem -LiteralPath $entry.Source -Filter $entry.Pattern | ForEach-Object {
    $destination = Join-Path $entry.Destination $_.Name
    if (Test-Path -LiteralPath $destination) {
      Write-Warning "Already exists, skipped: $destination"
      return
    }
    if ($PSCmdlet.ShouldProcess($destination, 'Install global Copilot customization')) {
      if ($CopyInsteadOfLink) {
        Copy-Item -LiteralPath $_.FullName -Destination $destination -Recurse
      } else {
        try {
          New-Item -ItemType SymbolicLink -Path $destination -Target $_.FullName -ErrorAction Stop | Out-Null
        } catch {
          Write-Warning "Symbolic link failed for $destination. Retry with -CopyInsteadOfLink. $($_.Exception.Message)"
        }
      }
    }
  }
}
Write-Host 'Installation attempted. Reload VS Code and verify agent/skill discovery.'
