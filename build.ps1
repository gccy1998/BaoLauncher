param([string]$Source,[string]$Tag,[string]$Repository,[string]$Output)
$ErrorActionPreference='Stop'
if($Tag -notmatch '^v\d+\.\d+\.\d+$' -or $Repository -notmatch '^[\w-]+/BaoLauncher$'){throw 'Invalid release settings'}
$d=Join-Path $Source 'src/AmericasLauncher'
$colors=@{'101014'='100B16';'121216'='1C1223';'1C1C21'='24172F';'202026'='291B33';'2A2A30'='382541';'16161A'='150D1D';'34343C'='462454';'26BBFF'='E29AFF';'0F7BD8'='B52C80';'1A88E6'='8741CB';'0B6ABD'='692997';'12324A'='372044'}
foreach($file in Get-ChildItem $d -Recurse -File -Include *.xaml,*.cs,*.csproj){
 $s=[IO.File]::ReadAllText($file.FullName)
 $s=$s.Replace('Americas Launcher','BaoLauncher').Replace('AMERICAS LAUNCHER','BAOLAUNCHER').Replace('/AmericasLauncher;component/','/BaoLauncher;component/')
 $s=$s.Replace('<AssemblyName>AmericasLauncher</AssemblyName>','<AssemblyName>BaoLauncher</AssemblyName>').Replace('Path.Combine(DataHome, "AmericasLauncher")','Path.Combine(DataHome, "BaoLauncher")')
 $s=$s.Replace('"assets", "lmb", "get-runtimes.ps1"', '"Data", "lmb", "get-runtimes.ps1"')
 if($file.Name -eq 'DarkColors.xaml'){
  foreach($key in $colors.Keys){$s=$s.Replace("#$key","#"+$colors[$key])}
 }
 if($file.Name -eq 'LauncherUpdateService.cs'){
  if(!$s.Contains('"isaac-btw/AmericasLauncher"')){throw 'Review upstream updater'}
  $s=$s.Replace('"isaac-btw/AmericasLauncher"','"'+$Repository+'"').Replace('AmericasLauncher.exe','BaoLauncher.exe').Replace('AmericasLauncher-{escapedTag}','BaoLauncher').Replace('AmericasLauncherUpdate','BaoLauncherUpdate')
  $s=$s.Replace('Downloading update...','Updating...').Replace('Updating... {percent}%','Updating... {Math.Min(85, percent * 85 / 100)}%').Replace('Checking the download...','Updating... 87%').Replace('Extracting update...','Updating... 90%').Replace('Installing update...','Updating... 95%').Replace('Restarting launcher...','Updating... 100%')
 }
 [IO.File]::WriteAllText($file.FullName,$s)
}
Copy-Item "$PSScriptRoot/logo.png" "$d/assets/logo.png" -Force
Copy-Item "$PSScriptRoot/logo.ico" "$d/assets/americas-logo.ico" -Force
dotnet publish "$d/AmericasLauncher.csproj" -c Release -r win-x64 --self-contained true "-p:Version=$($Tag.Substring(1))" -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -p:DebugType=none -o $Output
if($LASTEXITCODE -or !(Test-Path "$Output/BaoLauncher.exe")){throw 'Publish failed'}
if(Test-Path "$Output/assets/lmb/get-runtimes.ps1"){
 Move-Item "$Output/assets/lmb" "$Output/Data/lmb"
 [IO.Directory]::Delete("$Output/assets")
}
Copy-Item "$Source/LICENSE" "$Output/Data/LICENSE.txt"
"BaoLauncher $Tag - unofficial fork of Americas Launcher. Modified branding, theme and update endpoint. Source and build scripts at https://github.com/$Repository/releases/tag/$Tag" | Set-Content "$Output/Data/NOTICE.txt"
Copy-Item "$PSScriptRoot/Installation-Guide.html" "$Output/Installation-Guide.html"
Compress-Archive "$Output/*" "$Output/../BaoLauncher-$Tag-win-x64.zip" -Force

