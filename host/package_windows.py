"""Freeze both Windows applications. No deployment or signing."""
import os
from pathlib import Path
import subprocess
import sys


def main():
    if os.name != 'nt':
        raise SystemExit('Run on Windows with python -m pip install pyinstaller')
    here = Path(__file__).resolve().parent
    output = here.parent / 'build' / 'host'
    output.mkdir(exist_ok=True, parents=True)
    for script, name, mode in [('sender', 'FPGAer-GameSender', '--windowed'),
                               ('receiver', 'FPGAer-Audio', '--console')]:
        subprocess.run([sys.executable, '-m', 'PyInstaller', '--onefile', mode,
                        '--name', name, '--specpath', str(output),
                        '--workpath', str(output / 'work'), '--distpath', str(output),
                        str(here / (script + '.py'))], cwd=output, check=True)
        print(output / (name + '.exe'))


if __name__ == '__main__':
    main()
