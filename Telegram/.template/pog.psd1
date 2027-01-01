@{
	Name = 'Telegram'
	Architecture = 'x64'
	Version = '{{TEMPLATE:Version}}'

	Install = @{
		Url = '{{TEMPLATE:Url}}'
		Hash = '{{TEMPLATE:Hash}}'
	}

	Enable = {
		New-Directory "./data"
		# older Telegram versions used to support `-externalupdater` CLI flag that disabled the built-in updater but it was removed
		# instead, the updater can be turned off by adding a file that contains an absolute path to the Telegram binary
		New-File "./data/externalupdater.d/pog" -FixedContent ((Resolve-Path "./app/Telegram.exe") -replace "\\", "/")

		Export-Shortcut "Telegram" "./app/Telegram.exe" -Arguments "-workdir", "./data", "-noupdate"
	}
}

