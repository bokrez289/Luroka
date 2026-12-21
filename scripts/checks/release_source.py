"""Check local inputs; a local tag does not prove publication or licensing."""
import argparse
import hashlib
import os
from pathlib import Path
import plistlib
import re
import subprocess
import xml.etree.ElementTree as ET
import zipfile

ROOT = Path(__file__).resolve().parents[2]
RETIRED = set(Path(__file__).with_name('retired_artwork.sha256').read_text().split())


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def check_path(path):
    require(not re.search(r'(^|/)(app_icons|AlternateAppIcons\.xcassets|plezy\.icon)/|'
                          r'(plezy(_legacy|_custom)?\.png|plezy\.svg|(?:luroka|plezy)_adaptive_foreground\.svg)$',
                          path, re.I), f'Retired artwork: {path}')
    require(not re.search(r'/(?:ic_launcher|tv_banner)_(?!custom\.)[^/]+\.(xml|webp)$', path),
            f'Unexpected launcher resource: {path}')


def check_image(path, data):
    require(hashlib.sha256(data).hexdigest() not in RETIRED, f'Retired artwork bytes: {path}')


def check_apple(info):
    schemes = {s.lower() for row in info.get('CFBundleURLTypes', []) for s in row['CFBundleURLSchemes']}
    require('luroka' in schemes and 'plezy' not in schemes, 'Incorrect Apple URL registrations')
    for key in ('CFBundleIcons', 'CFBundleIcons~ipad'):
        require(not info.get(key, {}).get('CFBundleAlternateIcons'), 'Alternate icons found')


def git(*args):
    return subprocess.check_output(['git', *args], text=True).strip()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--production', action='store_true')
    parser.add_argument('--ipa', type=Path)
    args = parser.parse_args()
    if args.ipa:
        args.ipa = args.ipa.resolve()
    os.chdir(ROOT)
    spec = Path('pubspec.yaml').read_text()
    version, build = re.search(r'^version: ([\d.]+)\+(\d+)$', spec, re.M).groups()
    for path in ('LICENSE', 'THIRD_PARTY_NOTICES.md', 'BUILDING.md', 'ATTRIBUTION.md', 'SOURCE_CODE.md', 'MODIFICATIONS.md'):
        require(Path(path).read_text().strip(), f'Missing {path}')
    license_text = Path('LICENSE').read_text()
    require('Version 3, 29 June 2007' in license_text and 'edde746' in license_text, 'Missing GPL or credit')
    require('    - LICENSE\n' in spec and 'assets/app_icons/' not in spec, 'Incorrect asset manifest')
    for path in re.findall(r'^    - (assets/licenses/\S+)', spec, re.M):
        require(Path(path).is_file(), f'Missing {path}')
    for folder in ('assets', 'ios/Runner', 'ios/luroka.icon', 'tvos/Runner', 'android/app/src/main/res'):
        for path in Path(folder).rglob('*'):
            if not path.is_file():
                continue
            check_path(str(path))
            if path.suffix.lower() in ('.png', '.webp', '.svg'):
                check_image(path, path.read_bytes())
    for platform in ('ios', 'tvos'):
        check_apple(plistlib.loads(Path(platform, 'Runner/Info.plist').read_bytes()))
        require('AlternateAppIcons' not in Path(platform, 'Runner.xcodeproj/project.pbxproj').read_text(),
                'Alternate catalog reference')
    manifest = ET.parse('android/app/src/main/AndroidManifest.xml')
    schemes = {e.get('{http://schemas.android.com/apk/res/android}scheme', '').lower()
               for e in manifest.findall('.//data')}
    require('luroka' in schemes and 'plezy' not in schemes, 'Incorrect Android URL registrations')
    require(len(manifest.findall('.//activity-alias')) == 1, 'Check launcher aliases')
    if args.production:
        revision = os.environ.get('LUROKA_SOURCE_COMMIT', '')
        require(re.fullmatch('[a-f0-9]{40}', revision) and revision == git('rev-parse', 'HEAD'),
                'Set LUROKA_SOURCE_COMMIT to the full reviewed release commit')
        require(not git('status', '--porcelain'), 'Release checkout must be clean')
        require(git('rev-parse', f'refs/tags/v{version}^{{commit}}') == revision, 'Version tag mismatch')
    if args.ipa:
        with zipfile.ZipFile(args.ipa) as archive:
            for name in archive.namelist():
                check_path(name)
                if name.lower().endswith(('.png', '.webp', '.svg')):
                    check_image(name, archive.read(name))
            plist, = [name for name in archive.namelist() if re.fullmatch(r'Payload/[^/]+\.app/Info.plist', name)]
            info = plistlib.loads(archive.read(plist))
            check_apple(info)
            require((info['CFBundleShortVersionString'], info['CFBundleVersion']) == (version, build),
                    'IPA version/build does not match pubspec')
            prefix = plist.removesuffix('Info.plist') + 'Frameworks/App.framework/flutter_assets/'
            for name in ['LICENSE', *re.findall(r'^    - (assets/licenses/\S+)', spec, re.M)]:
                require(archive.read(prefix + name) == Path(name).read_bytes(), f'IPA notice mismatch: {name}')
    print(f'Local checks passed for {version}+{build}')


if __name__ == '__main__':
    main()
