
SHELL       ::= bash
.SHELLFLAGS ::= -Eeuo pipefail -c

MAKEFLAGS += --no-builtin-rules
MAKEFLAGS += --silent
MAKEFLAGS += --warn-undefined-variables

MAKEFILEDIR_ ::= $(CURDIR)/share/mk
MK ::= $(wildcard ${MAKEFILEDIR_}/*) GNUmakefile

include ${MAKEFILEDIR_}/configure.mk

.PHONY: all
all:
	@echo 'pass-${EXT} is a shell script and does not need compilation, it can be simply executed.'
	@echo 'To install it try "make install" instead.'

.SECONDEXPANSION:

include ${MAKEFILEDIR_}/help.mk
include ${MAKEFILEDIR_}/lint.mk
include ${MAKEFILEDIR_}/build.mk
include ${MAKEFILEDIR_}/check.mk
include ${MAKEFILEDIR_}/install.mk
include ${MAKEFILEDIR_}/version.mk
include ${MAKEFILEDIR_}/dist.mk
include ${MAKEFILEDIR_}/release.mk


.PHONY: nothing
nothing:;

${MK}::;

.DELETE_ON_ERROR:
