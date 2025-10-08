setlocal

echo building patch for %1

set BITS=%1
set BITSFILE=Microsoft.NETCore.App.Runtime.linux-x64.10.0.0-alpha.%1.nupkg

if not exist %BITSFILE% (
    echo downloading %BITSFILE%
    powershell -command "Invoke-WebRequest -Uri 'https://pkgs.dev.azure.com/dnceng/public/_apis/packaging/feeds/dotnet10/nuget/packages/Microsoft.NETCore.App.Runtime.linux-x64/versions/10.0.0-alpha.%BITS%/content' -OutFile '%BITSFILE%'"
) else (
    echo using existing %BITSFILE%
)

rmdir /s /q packs
mkdir packs
copy %BITSFILE% packs

@rem --progress=plain

docker build --build-arg TARGET_FRAMEWORK=net9.0 -t lambda-coldstart-issue:net10.0-%1 . 

@echo run docker run --rm -it --cap-add PERFMON -p 9000:8080 -v "$(pwd):/var/traces" --cpus=0.1 --entrypoint bash lambda-coldstart-issue::net10.0-%1

