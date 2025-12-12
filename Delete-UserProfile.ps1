<#
.SYNOPSIS
Deletes the user profile for a specified account.

.DESCRIPTION
Removes both the Win32_UserProfile entry and the profile directory.

.PARAMETER UserName
The account name whose profile should be deleted.

.EXAMPLE
.\Delete-UserProfile.ps1 -UserName "imageupdate"
#>

[CmdletBinding()]
param (
    [Parameter(Mandatory=$true)]
    [string]$UserName
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

try {
    # Get the local account object
    $user = Get-CimInstance Win32_UserAccount -Filter "Name = '$UserName'"
    if (-not $user) {
        Write-Warning "User '$UserName' not found."
        exit 1
    }

    $sid = $user.SID

    # Remove the profile via Win32_UserProfile
    $profile = Get-CimInstance Win32_UserProfile -Filter "SID = '$sid'"
    if ($profile) {
        Write-Verbose "Removing profile for SID $sid..."
        $profile | Remove-CimInstance
    }

    # Remove the profile directory if it still exists
    $profilePath = Join-Path 'C:\Users' $UserName
    if (Test-Path $profilePath) {
        Write-Verbose "Deleting profile directory $profilePath..."
        Remove-Item $profilePath -Recurse -Force
    }

    Write-Output "Profile for '$UserName' deleted successfully."
    exit 0
}
catch {
    Write-Error "Failed to delete profile for '$UserName': $_"
    exit 1
}
