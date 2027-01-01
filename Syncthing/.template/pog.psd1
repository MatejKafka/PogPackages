@{
	Name = "Syncthing"
	Version = "{{TEMPLATE:Version}}"
	Architecture = "x64"

	Install = @{
		Url = "{{TEMPLATE:Url}}"
		Hash = "{{TEMPLATE:Hash}}"
	}

	Enable = {
		New-Directory "./config"
		New-Directory "./data"
		New-Directory "./logs"

		$CmdArgs = "--data", "./data", "--config", "./config"
		# before 2.0.0, log file does not have an env var
		# in later versions, --logfile is only supported for the `serve` subcommand so we use the env var instead
		if ([Pog.PackageVersion]$this.Version -lt "2.0.0") {
			$CmdArgs += "--logfile", "./logs/syncthing.log"
		}

		Export-Command "syncthing" "./app/syncthing.exe" -Arguments $CmdArgs -Environment @{
			STNODEFAULTFOLDER = "true"
			STNOUPGRADE = "true"
			STLOGFILE = "./logs/syncthing.log"
		}
	}
}
