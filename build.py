"""AX7020 source build. All generated products stay outside the source folders."""
import argparse
import ast
import json
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parent
CORES = {p.parent.name: p for p in sorted((ROOT / "projects").glob("*/system_project.tcl"))}


LOCAL = json.loads((ROOT / "docs/local-inputs.json").read_text(encoding="utf-8"))


def paths_for(script):
    return re.findall(r"^(?:rtl|constraint|design_bd|hook \w+|set drp) \{([^}]+)\}",
                      script.read_text(encoding="utf-8"), re.M)


def verify_inputs(cores, source):
    required = sorted({name for core in cores for name in paths_for(CORES[core]) if name in LOCAL})
    errors = []
    for name in required:
        path = source / name if source else None
        if not path or not path.is_file():
            errors.append("missing " + name)
        elif hashlib.sha256(path.read_bytes()).hexdigest() != LOCAL[name]["sha256"]:
            errors.append("digest mismatch " + name)
    if errors:
        raise SystemExit("Provide the approved local files via --inputs DIR (see docs/rebuild.md)\n" +
                         "\n".join(errors))
    print(f"Verified {len(required)} external inputs")


def check():
    def require(condition, detail):
        if not condition:
            raise SystemExit(f"Check failed: {detail}")

    require(len(CORES) == 21, "expected 21 hardware projects")
    for file in (ROOT / "library").rglob("*"):
        require(file.suffix.lower() not in {".vhd", ".vhdl", ".vho", ".dcp", ".xci", ".bit", ".xpr"},
                f"unexpected design input: {file}")
    referenced = set()
    for core, script in CORES.items():
        text = script.read_text(encoding="utf-8")
        paths = paths_for(script)
        rtl_paths = re.findall(r"^rtl \{([^}]+)\}", text, re.M)
        require(len(rtl_paths) == len(set(rtl_paths)), f"{core} duplicate input")
        referenced.update(paths)
        files = [ROOT / p for p in paths if p not in LOCAL]
        for p in paths:
            if p in LOCAL:
                require(not (ROOT / p).exists(), f"Private input inside repository: {p}")
                require(re.fullmatch("[0-9a-f]{64}", LOCAL[p]["sha256"]), p)
        for file in files:
            require(file.is_file() and ROOT in file.resolve().parents, file)
        bd, = [p for p in files if p.suffix == ".bd"]
        design = bd.read_text(encoding="utf-8")
        require(json.loads(design)["design"]["design_info"]["device"] == "xc7z020clg400-2", bd)
        top = re.search(r"^set top (\w+)", text, re.M)[1]
        refs = set(re.findall(r'"ref_name":\s*"(\w+)"', design)) | {top}
        rtl = "\n".join(p.read_text(encoding="latin-1") for p in files
                        if p.suffix in {".v", ".sv", ".vhd", ".vhdl"})
        units = {s.lower() for s in re.findall(r"\b(?:module|entity)\s+(\w+)", rtl, re.I)}
        for name in paths:
            if name in LOCAL:
                units.update(n.lower() for n in LOCAL[name].get("modules", []))
        for module in refs:
            require(module.lower() in units, f"{core} missing {module}")
        repo = ROOT / re.search(r"^set repo (\S+)", text, re.M)[1]
        components = list(repo.rglob("component.xml"))
        require(len(components) == 2, repo)
        for xml in components:
            for tag in ET.parse(xml).findall(".//{*}file/{*}name"):
                path = xml.parent / tag.text
                require(path.is_file() or path.relative_to(ROOT).as_posix() in LOCAL, path)
        print(f"{core:8} {top:25} {len(files):3} packaged, {len(paths)-len(files)} external")
    require(not set(LOCAL) - referenced, "unused entries in local-inputs.json")
    require((ROOT / "library/data/common/900h.uc").is_file(), "NGP microcode")
    for f in (ROOT / "library/hooks").glob("*.tcl"):
        for name in re.findall(r"\[file dirname \[info script\]\] ([\w.]+)\]", f.read_text()):
            require((f.parent / name).is_file(), name)
    for f in (ROOT / "host").glob("*.py"):
        ast.parse(f.read_text(encoding="utf-8"), filename=f.name)
    ps = ROOT / "ps"
    sources = (ps / "sources.txt").read_text().splitlines()
    for name in sources:
        require((ps / name).is_file(), name)
    for flag in (ps / "flags.txt").read_text().splitlines():
        if flag.startswith(("-I", "./")):
            require((ps / flag.removeprefix("-I")).exists(), flag)
    print(f"Checked {len(CORES)} designs and {len(sources)} ARM translation units")


def build_pl(args):
    vivado = shutil.which(os.getenv("VIVADO", "vivado"))
    if not vivado:
        raise SystemExit("Vivado not found. Load the 2025.2 environment or set VIVADO.")
    output = args.out.resolve()
    output.mkdir(parents=True, exist_ok=True)
    log = output / (args.core + ".log")
    cmd = [vivado, "-mode", "batch", "-nojournal", "-log", log.name,
           "-source", str(ROOT / "scripts/build.tcl"), "-tclargs", args.core, args.action, str(args.jobs)]
    env = dict(os.environ, AX7020_INPUTS=str(args.inputs.resolve()))
    subprocess.run(cmd, cwd=output, env=env, check=True)
    # Some Windows launchers return zero even if the Tcl script failed.
    marker = f"BUILD_OK {args.core} {args.action}"
    if not log.is_file() or marker not in log.read_text(errors="replace").splitlines():
        raise SystemExit(f"Build did not complete. Inspect {log}")
    inputs = output / args.core / "inputs.txt"
    subprocess.run([sys.executable, "-B", str(ROOT / "scripts/gate.py"), str(inputs)], check=True)
    if args.action == "bit":
        sys.path.insert(0, str(ROOT / "ps"))
        from images import convert
        data, digest, stamp = convert(output / args.core / (args.core.upper() + ".bit"))
        dest = output / (args.core + ".bin")
        with dest.open("xb") as stream:
            stream.write(data)
        print(f"{dest}  SHA256={digest.hex()}  USR_ACCESS=0x{stamp:08x}")
    print(output / args.core / (args.core + ".xpr"))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="action", required=True)
    for name in ("list", "check", "host-test", "host", "audio"):
        commands.add_parser(name)
    commands.choices["check"].add_argument("--inputs", type=Path)
    commands.add_parser("selftest")
    ps = commands.add_parser("ps")
    ps.add_argument("--reference-inputs", type=Path)
    ps.add_argument("--verify", action="store_true")
    ps.add_argument("--images", type=Path, help="folder with seven backend .bin images and optional psx/ngp/ngpc/gng images")
    for name in ("project", "rtl", "synth", "bit"):
        sub = commands.add_parser(name)
        sub.add_argument("cores", nargs="+", choices=[*CORES, "all"])
        sub.add_argument("--inputs", type=Path)
        sub.add_argument("-j", "--jobs", type=int, default=2)
        sub.add_argument("--out", type=Path, default=ROOT / "build" / name)
    args = parser.parse_args()
    if args.action == "list":
        print(" ".join(CORES))
    elif args.action == "check":
        check()
        if args.inputs:
            verify_inputs(CORES, args.inputs)
    elif args.action == "selftest":
        check()
        subprocess.run([sys.executable, "-B", "-m", "unittest", "discover", "-s", "tests"], cwd=ROOT, check=True)
    elif args.action == "ps":
        cmd = [sys.executable, str(ROOT / "ps/build.py")]
        if args.reference_inputs:
            cmd.extend(["--reference-inputs", str(args.reference_inputs.resolve())])
        if args.verify:
            cmd.append("--verify")
        if args.images:
            cmd.extend(["--images", str(args.images.resolve())])
        subprocess.run(cmd, check=True)
    elif args.action in {"host-test", "host", "audio"}:
        cmd = {"host-test": ["-m", "unittest", "discover", "-v"],
               "host": ["sender.py"], "audio": ["receiver.py"]}[args.action]
        subprocess.run([sys.executable, "-B", *cmd], cwd=ROOT / "host", check=True)
    else:
        if args.jobs < 1:
            parser.error("jobs must be a positive integer")
        cores = list(CORES) if args.cores == ["all"] else args.cores
        if "all" in cores or len(set(cores)) != len(cores):
            parser.error("choose all or a list of distinct core names")
        # Check all destinations before launching the first long build.
        for core in cores:
            names = [core, core + ".log"]
            if args.action == "bit":
                names.append(core + ".bin")
            for name in names:
                if (args.out / name).exists():
                    parser.error(f"{args.out / name} exists. Use --out with a new directory.")
        verify_inputs(cores, args.inputs)
        for core in cores:
            args.core = core
            print(f"Building {args.action} for {core}", flush=True)
            build_pl(args)


if __name__ == "__main__":
    main()
