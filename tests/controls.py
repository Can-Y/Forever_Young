"""Offline V26–V28 controller and ROM reader regression. Linux or WSL."""
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
RTL = ROOT / 'library/rtl'
TESTS = ROOT / 'tests'
PORT = ROOT / 'ps/ax7z020_linux/port'


def run(command, cwd, marker=None):
    proc = subprocess.run(command, cwd=cwd, check=True, timeout=90,
                          stdout=subprocess.PIPE, text=True)
    if marker and (marker not in proc.stdout or 'FAIL' in proc.stdout):
        raise SystemExit(proc.stdout or f'Missing {marker}')
    if proc.stdout:
        print(proc.stdout.rstrip())


def main():
    with tempfile.TemporaryDirectory(prefix='ax28-') as td:
        tmp = Path(td)
        for test in ('test', 'test_edges'):
            cmd = ['cc', '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror',
                   '-I', PORT, TESTS / (test + '.c'), '-o', tmp / test]
            if test == 'test_edges':
                cmd.append(PORT / 'usb_pad.c')
            run(cmd, tmp)
            run([tmp / test], tmp, 'PASS')
        run(['iverilog', '-g2012', '-s', 'test_reader', '-o', 'reader',
             TESTS / 'test_reader.sv', RTL / 'neogeo/neo_machine_reader.sv'], tmp)
        run(['vvp', 'reader'], tmp, '500 random reads')
        md = (RTL / 'md/md_core.sv').read_text()
        if '.JOY_1(joy),.JOY_2(joy2)' not in md:
            raise SystemExit('MD second player disconnected')
        mapping = md[md.index(' wire [11:0] joy2='):md.index(' md_cart cart(')]
        (tmp / 'md_mapping.v').write_text(
            'module md_mapping(input [15:0] buttons,output [11:0] p1,p2);\n' +
            mapping + 'assign p1=joy;assign p2=joy2;\nendmodule\n')
        for core in ('cps1', 'cps15', 'cps2'):
            files = ['fds_nes/nes_joypad.sv', 'fds_nes/usb_joystick_guard.sv',
                     'snes/snes_abi32_buttons.sv', 'snes/snes_pad_serial_candidate.sv',
                     'neogeo/neogeo_usb_buttons.sv', 'neogeo/neogeo_usb_abi32.sv',
                     'common/cps_mailbox.sv', core + '/cps_pad.sv']
            run(['iverilog', '-g2012', '-s', 'tb_dual', '-o', 'dual',
                 TESTS / 'tb_dual.sv', 'md_mapping.v', *[RTL / name for name in files]], tmp)
            print(core, end=' ')
            run(['vvp', 'dual'], tmp, 'PASS dual')


if __name__ == '__main__':
    main()
