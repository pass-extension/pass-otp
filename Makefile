#!/usr/bin/make -f

MAKEFLAGS += --silent

EXT ?= otp

prefix ?= /usr/local
libdir ?= ${prefix}/lib
libexecdir ?= ${libdir}  # It should be $exec_prefix/libexec, but pass(1) uses $libdir.
datarootdir ?= ${prefix}/share
mandir ?= ${datarootdir}/man
man1dir ?= ${mandir}/man1
bashcompdir ?= ${datarootdir}/bash-completion/completions
zshcompdir ?= ${datarootdir}/zsh/site-functions

SYSTEM_EXTENSION_DIR ?= ${libexecdir}/password-store/extensions

INSTALL ?= install
INSTALL_DATA ?= $(INSTALL) -m 0644
INSTALL_PROGRAM ?= $(INSTALL) -m 0755

MANPAGES ::= $(shell find share/man/* -type f | grep '/pass-${EXT}.*\.1$$' | sort)

all:
	@echo 'pass-${EXT} is a shell script and does not need compilation, it can be simply executed.'
	@echo 'To install it try "make install" instead.'

install_share:
	${INSTALL_DATA} -D share/bash-completion/completions/pass-${EXT} '${DESTDIR}${bashcompdir}/pass-${EXT}'
	${INSTALL_DATA} -D share/zsh/site-functions/_pass-${EXT} '${DESTDIR}${zshcompdir}/_pass-${EXT}'
	${INSTALL_DATA} -D -t '${DESTDIR}${man1dir}/' ${MANPAGES}

install: install_share
	${INSTALL_PROGRAM} -D ${EXT}.bash '${DESTDIR}${SYSTEM_EXTENSION_DIR}/${EXT}.bash'
	@echo 'pass-${EXT} is installed successfully'

COVERAGE ?= true
TMP ?= /tmp/tests/pass-${EXT}
PASS_TEST_OPTS ?= --verbose --immediate --root=/tmp/sharness
T = $(sort $(wildcard tests/*.sh))
export COVERAGE TMP
tests: $(T)
	tests/results
$(T):
	$@ $(PASS_TEST_OPTS)

lint:
	shellcheck --shell=bash ${EXT}.bash tests/commons tests/results tests/xclip tests/fake-* tests/*.sh

check: lint tests

.PHONY: install tests $(T) lint check
