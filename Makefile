project_name = elogtool

include scripts/make/variables.mk
include scripts/make/toolchain.mk

.PHONY: all usage

all: $(BIN)

usage:
	@echo "usage: make [variables] [all|clean]"
	@echo "-----"
	@echo "examples:"
	@echo "make VERBOSE=1 CROSS_COMPILE=aarch64-linux-musl- OUTPUT=build/aarch64 all"

include scripts/make/build.mk
include scripts/make/cleanup.mk
