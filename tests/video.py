"""Portable self-checks for the TMDS encoder and AXI clock register interface."""
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
ip = root / "library/ip/ip"
cases = [
    ("tb_codec", "tb_video.v", "rgb2dvi_v1_3/src/hdmi.v", "PASS TMDS"),
    ("tb_clock", "tb_clock.v", "axi_dynclk_v1_0/src/dynclk.v", "PASS AXI/DRP"),
]
with tempfile.TemporaryDirectory() as work:
    for top, bench, rtl, marker in cases:
        subprocess.run(["iverilog", "-g2001", "-s", top, "-o", top,
                        root / "tests" / bench, ip / rtl], cwd=work, check=True, timeout=60)
        result = subprocess.run(["vvp", top], cwd=work, text=True, capture_output=True,
                                check=True, timeout=60)
        print(result.stdout, end="")
        if marker not in result.stdout or "FAIL" in result.stdout:
            raise SystemExit(f"{top} did not pass: {result.stderr}")
