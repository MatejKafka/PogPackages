@{
	Name = 'Audacity'
	Architecture = 'x64'
	Version = '{{TEMPLATE:Version}}'

	Install = @{
		Url = '{{TEMPLATE:Url}}'
		Hash = '{{TEMPLATE:Hash}}'
		# archive for 3.7.0 includes a random __MACOSX dir
		Subdirectory = 'Audacity-*'
	}

	Enable = {
		# Audacity 3 and 4 have different portable mode config, dir layout,...
		if ([Pog.PackageVersion]$this.Version -ge "4.0.0") {
			& $this._Enable4
		} else {
			& $this._Enable3
		}
	}

	_Enable4 = {
		New-Directory "./data"
		# TODO: updater
		New-File "./data/AppData/Audacity/Audacity4.ini" {"[application]", "checkForUpdate=false"}

		Export-Shortcut "Audacity" "./app/bin/Audacity4.exe" -Arguments "--user-data-dir", "./data" -Environment @{
			QSG_RHI_DISABLE_DISK_CACHE = 1
			QT_DISABLE_SHADER_DISK_CACHE = 1
		}
	}

	_Enable3 = {
		# https://github.com/audacity/audacity/blob/51febec851647ccc2d5c0a96723d2532b7f4077c/libraries/lib-files/PathList.cpp#L144
		Write-Warning "Audacity 3 always creates 'AppData/Local/Audacity', even though it does not write anything there."

		New-Directory "./cache"
		New-Symlink "./app/Portable Settings" "./data" Directory

		# TODO: updater
		New-File "./data/Audacity.cfg" $this._DefaultConfigSb

		Disable-DisplayScaling "./app/Audacity.exe"
		Export-Shortcut "Audacity" "./app/Audacity.exe"
	}

	_DefaultConfigSb = {@"
WantAssociateFiles=0
[Directories]
TempDir=$((Resolve-Path "./cache") -replace "\\", "\\")
[Update]
DefaultUpdatesChecking=0
"@}
}
