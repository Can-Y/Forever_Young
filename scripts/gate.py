"""Check the actual synthesis list. An IP directory alone is not an exception."""
from pathlib import Path
import sys,re,hashlib
here=Path(__file__).resolve().parent
approved=set(tuple(x.split('  ',1)) for x in (here/'vendor.sha256').read_text().splitlines())
def audit(paths):
    failures=[]; allowed=0; checked=0
    for name in paths:
        p=Path(name)
        if not p.is_file():
            failures.append('missing '+name)
            continue
        if p.suffix.lower() in ('.dcp','.edf','.edif','.ngc','.ngd'):
            failures.append('unverified netlist '+name)
        if p.suffix.lower() in ('.v','.sv'):checked+=1
        if p.suffix.lower() not in ('.vhd','.vhdl','.vho','.vht'):continue
        real=p.resolve()
        if re.search(r'/(?:ip|ipshared)/',real.as_posix(),re.I) and (hashlib.sha256(real.read_bytes()).hexdigest(),real.name) in approved:
            allowed+=1
        else:failures.append('unapproved VHDL '+name)
    if not checked:failures.append('missing RTL')
    print('Verilog/SV',checked,'vendor',allowed,'rejected',len(failures))
    if failures: raise SystemExit('\n'.join(failures[:8]))
if __name__=='__main__':
    audit(Path(sys.argv[1]).read_text(encoding='utf-8-sig').splitlines())
