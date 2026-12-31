#!/usr/bin/env bash
# Pack native files and replay this repository's tests through the installed package.
# Usage: csharp/pack.sh [native-dir], containing <rid>/native/<library file>.
set -euo pipefail
cd "$(dirname "$0")/.."
command -v dotnet >/dev/null 2>&1 || { echo "csharp/pack.sh: required tool dotnet is not installed" >&2; exit 1; }
export DOTNET_CLI_TELEMETRY_OPTOUT=1 DOTNET_NOLOGO=1 DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1
unset RMB_CAPI_LIBRARY LD_LIBRARY_PATH DYLD_LIBRARY_PATH
out="$PWD/target/csharp"
version=$(sed -n 's/^version = "\([^"]*\)"/\1/p' Cargo.toml | head -n 1)
[ -n "$version" ] || { echo "csharp/pack.sh: no version in Cargo.toml" >&2; exit 1; }
proj_version=$(sed -n 's|.*<Version>\(.*\)</Version>.*|\1|p' csharp/Ricemath.Blackhole.csproj)
[ "$proj_version" = "$version" ] || { echo "csharp/pack.sh: csproj version differs from Cargo.toml" >&2; exit 1; }
mkdir -p "$out"
native="${1:-}"
if [ -z "$native" ]; then
  case "$(uname -s)-$(uname -m)" in
    Linux-x86_64) rid=linux-x64; file=libricemath_blackhole_capi.so ;;
    Linux-aarch64|Linux-arm64) rid=linux-arm64; file=libricemath_blackhole_capi.so ;;
    Darwin-x86_64) rid=osx-x64; file=libricemath_blackhole_capi.dylib ;;
    Darwin-arm64) rid=osx-arm64; file=libricemath_blackhole_capi.dylib ;;
    MINGW*-x86_64|MSYS*-x86_64) rid=win-x64; file=ricemath_blackhole_capi.dll ;;
    *) echo "csharp/pack.sh: unknown platform $(uname -s)-$(uname -m)" >&2; exit 1 ;;
  esac
  built="${CARGO_TARGET_DIR:-target}/release/$file"
  [ -f "$built" ] || { echo "csharp/pack.sh: build the C library first ($built)" >&2; exit 1; }
  native=$(mktemp -d "$out/native-local.XXXXXX")
  mkdir -p "$native/$rid/native"
  cp "$built" "$native/$rid/native/"
fi
native="$(cd "$native" && pwd)"
# Fresh consumer and cache prevent an earlier package from satisfying the replay.
python3 -I - "$out" <<'PY'
import pathlib
import shutil
import sys

out = pathlib.Path(sys.argv[1])
for name in ('pkg', 'pkgtest', 'pkgcache'):
    path = out / name
    if path.exists():
        shutil.rmtree(path)
    path.mkdir()
PY
dotnet pack csharp/Ricemath.Blackhole.csproj -c Release -p:NativeDir="$native" -p:PackageOutputPath="$out/pkg" -warnaserror
nupkg="$out/pkg/RiceMath.Blackhole.$version.nupkg"
[ -f "$nupkg" ] || { echo "csharp/pack.sh: package was not made" >&2; exit 1; }
python3 -I - "$nupkg" "$version" "$native" <<'PY'
import pathlib
import sys
import xml.etree.ElementTree as ET
import zipfile

package, version, native = sys.argv[1:]
def need(condition, message):
    if not condition:
        sys.exit('csharp/pack.sh: package check failed: ' + message)

with zipfile.ZipFile(package) as archive:
    names = archive.namelist()
    spec = ET.fromstring(archive.read(next(n for n in names if n.endswith('.nuspec'))))
    ns = {'n': spec.tag.split('}')[0].lstrip('{')}
    metadata = spec.find('n:metadata', ns)
    for key, value in {
        'id': 'RiceMath.Blackhole', 'version': version, 'authors': 'Kevin J. Rice',
        'license': 'MIT OR Apache-2.0', 'readme': 'README.md',
    }.items():
        need(metadata.findtext('n:' + key, namespaces=ns) == value, key)
    need(metadata.findtext('n:projectUrl', namespaces=ns).rstrip('/') == 'https://ricemath.com', 'project URL')
    need(metadata.find('n:license', ns).get('type') == 'expression', 'licence expression')
    need(metadata.find('n:repository', ns).get('url') == 'https://github.com/ricemath/ricemath-blackhole', 'repository')
    need(not spec.findall('.//n:dependency', ns), 'no package dependency')
    need(archive.read('README.md') == pathlib.Path('csharp/README.md').read_bytes(), 'readme')
    need(any(n.endswith('/Ricemath.Blackhole.xml') for n in names), 'XML documentation')
    files = sorted(p for p in pathlib.Path(native).glob('*/native/*') if p.is_file())
    need(bool(files), 'native files supplied')
    expected = {'linux-x64': 'libricemath_blackhole_capi.so', 'linux-arm64': 'libricemath_blackhole_capi.so',
                'osx-x64': 'libricemath_blackhole_capi.dylib', 'osx-arm64': 'libricemath_blackhole_capi.dylib',
                'win-x64': 'ricemath_blackhole_capi.dll'}
    for rid in pathlib.Path(native).iterdir():
        need(rid.name in expected, 'supported RID: ' + rid.name)
        need([p.name for p in files if p.parent.parent == rid] == [expected.get(rid.name)], 'one native library per RID')
    packed = set()
    for file in files:
        name = 'runtimes/' + file.relative_to(native).as_posix()
        need(name in names and archive.read(name) == file.read_bytes(), name)
        packed.add(name)
    need(packed == {n for n in names if n.startswith('runtimes/')}, 'exact native asset list')
print('NuGet package: metadata, readme, native files and version ' + version + ' agree')
PY
cp csharp/tests/*.cs "$out/pkgtest/"
cat > "$out/pkgtest/PackageReplay.csproj" <<XML
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <AssemblyName>Ricemath.Blackhole.PackageTests</AssemblyName>
    <RootNamespace>Ricemath.Blackhole.Tests</RootNamespace>
    <TargetFramework>net10.0</TargetFramework>
    <Nullable>enable</Nullable>
    <ImplicitUsings>enable</ImplicitUsings>
    <TreatWarningsAsErrors>true</TreatWarningsAsErrors>
    <RestorePackagesPath>$out/pkgcache</RestorePackagesPath>
  </PropertyGroup>
  <ItemGroup>
    <PackageReference Include="RiceMath.Blackhole" Version="$version" />
  </ItemGroup>
</Project>
XML
cat > "$out/pkgtest/NuGet.Config" <<XML
<configuration>
  <packageSources><clear /><add key="local" value="$out/pkg" /></packageSources>
  <fallbackPackageFolders><clear /></fallbackPackageFolders>
</configuration>
XML
dotnet restore "$out/pkgtest/PackageReplay.csproj" --configfile "$out/pkgtest/NuGet.Config" --source "$out/pkg"
dotnet build "$out/pkgtest/PackageReplay.csproj" --no-restore -o "$out/pkgtest/out"
RMB_REPO_ROOT="$PWD" dotnet "$out/pkgtest/out/Ricemath.Blackhole.PackageTests.dll"
