HOST_ARCH := $(shell uname -m)
CROSS_COMPILE ?=
VERBOSE ?= 0

ifeq ($(VERBOSE),1)
Q :=
else
Q := @
endif

MAKE ?= make
SHELL := /bin/bash
CC := $(CROSS_COMPILE)gcc

RM ?= rm
MKDIR ?= mkdir
LDD ?= ldd
FILE ?= file
