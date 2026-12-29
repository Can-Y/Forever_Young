PYTHON ?= python3
CORE ?= nes
JOBS ?= 2
INPUTS ?=
.PHONY: list check selftest project rtl synth bit ps host-test host audio

list check selftest ps host-test host audio:
	$(PYTHON) build.py $@

project rtl synth bit:
	$(PYTHON) build.py $@ $(CORE) -j $(JOBS) $(if $(INPUTS),--inputs "$(INPUTS)")
