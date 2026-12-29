"""Build the Linux armhf menu from the reviewed v28 translation units."""
import argparse
import hashlib
import json
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import os
import shutil
import subprocess
import tempfile
from images import bind

HERE = Path(__file__).resolve().parent
REFERENCE = '475089f0484e768b3e9beea9605394363f1fdd79373a4a937eb8d7e1be330cc1'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('-j', '--jobs', type=int, default=4)
    parser.add_argument('--cc', default=os.getenv('CC', 'arm-linux-gnueabihf-gcc'))
    parser.add_argument('--verify', action='store_true', help='check the selected V28 build against its reference digest')
    parser.add_argument('--images', type=Path)
    parser.add_argument('--reference-inputs', type=Path, help='authorized original menu assets in the original tree layout')
    opts = parser.parse_args()
    cc = shutil.which(opts.cc)
    if not cc or opts.jobs < 1:
        parser.error('Install gcc-arm-linux-gnueabihf and select a positive job count')
    out = HERE.parent / 'build' / 'ps'
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='ax7020-') as temp:
        # Local scratch space keeps WSL builds fast on Windows checkouts.
        src = Path(temp) / 'ps'
        shutil.copytree(HERE, src)
        if opts.reference_inputs:
            metadata = json.loads((HERE.parent / 'docs/menu-inputs.json').read_text())
            for name, expected in metadata.items():
                asset = (opts.reference_inputs / name).read_bytes()
                if hashlib.sha256(asset).hexdigest() != expected:
                    raise SystemExit(f'Wrong reference input: {name}')
                (src / Path(name).relative_to('ps')).write_bytes(asset)
        images = bind(src, opts.images) if opts.images else {}
        flags = (src / 'flags.txt').read_text().splitlines()
        files = (src / 'sources.txt').read_text().splitlines()

        if not opts.reference_inputs:
            flags.append('-DAX7020_EXTERNAL_BOOTIX')

        def compile_one(item):
            index, name = item
            obj = f'{index}.o'
            subprocess.run([cc, *flags, '-c', name, '-o', obj], cwd=src, check=True)
            return obj

        with ThreadPoolExecutor(opts.jobs) as pool:
            objects = list(pool.map(compile_one, enumerate(files)))
        exe = src / 'resident_menu_abi32'
        subprocess.run([cc, '-static', '-pthread', *objects, '-o', exe], cwd=src, check=True)
        binary = exe.read_bytes()
        if any(value not in binary for value in images.values()):
            raise SystemExit('A selected image digest is absent from the ARM executable')
        digest = hashlib.sha256(binary).hexdigest()
        print(f'SHA256 {digest}  {exe.name}')
        if opts.reference_inputs and not images:
            out = out / 'reference'
            out.mkdir(exist_ok=True)
        metadata = json.loads((HERE.parent / 'docs/v28.json').read_text())
        expected = REFERENCE if opts.reference_inputs else metadata['public_arm_sha256']
        variant = 'production' if opts.reference_inputs else 'public'
        if digest == expected:
            print(f'Matches the V28 {variant} ARM digest')
        elif opts.verify:
            raise SystemExit(f'V28 {variant} digest mismatch. Check the compiler, libc and inputs.')
        if images:
            out = out / 'custom'
            out.mkdir(exist_ok=True)
            (out / 'backends.sha256').write_text(''.join(
                f'{value.hex()}  {name}.bin\n' for name, value in images.items()))
        shutil.copy2(exe, out / exe.name)


if __name__ == '__main__':
    main()
