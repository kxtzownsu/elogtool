## directories ##
PROJECT_DIR := $(abspath .)
BUILD_DIR ?= build
WORK_DIR := $(abspath $(PROJECT_DIR)/$(BUILD_DIR))
VBOOT_DIR := $(PROJECT_DIR)/src/vboot

## files ##
OUTPUT ?= $(project_name)
BIN := $(WORK_DIR)/$(OUTPUT)
VBOOT_LIB := $(WORK_DIR)/vboot_lib/libvboot_host.a

OBJS := $(WORK_DIR)/elogtool.o \
	$(WORK_DIR)/eventlog.o \
	$(WORK_DIR)/valstr.o \
	$(WORK_DIR)/elog.o \
	$(WORK_DIR)/common.o \
	$(WORK_DIR)/flashrom.o

## flags ##
CPPFLAGS := -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_SVID_SOURCE -D_GNU_SOURCE
CPPFLAGS += -I$(PROJECT_DIR)/include
CPPFLAGS += -include $(PROJECT_DIR)/include/commonlib/bsd/compiler.h
CPPFLAGS += -I$(VBOOT_DIR)/firmware/include
CPPFLAGS += -I$(VBOOT_DIR)/firmware/2lib/include
CPPFLAGS += -I$(VBOOT_DIR)/host/include
CPPFLAGS += -I$(VBOOT_DIR)/host/lib/include

CFLAGS := -Werror -Wall -Wextra -Wshadow -Wcast-qual -Wmissing-prototypes
CFLAGS += -Wredundant-decls -Wstrict-prototypes -Wwrite-strings
CFLAGS += -O2 -std=c11

LDFLAGS := -static
