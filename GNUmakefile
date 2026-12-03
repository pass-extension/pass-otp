
SHELL       ::= bash
.SHELLFLAGS ::= -Eeuo pipefail -c

MAKEFLAGS += --silent
MAKEFLAGS += --warn-undefined-variables

EXT ?= otp

DESTDIR ?=

PREFIX ?= /usr/local
prefix ?= ${PREFIX}
LIBDIR ?= ${prefix}/lib
libdir ?= ${LIBDIR}
MANDIR ?= ${prefix}/share/man
mandir ?= ${MANDIR}
SYSTEM_EXTENSION_DIR ?= ${libdir}/password-store/extensions
BASHCOMPDIR ?= ${prefix}/share/bash-completion/completions
bashcompdir ?= ${BASHCOMPDIR}
ZSHCOMPDIR ?= ${prefix}/share/zsh/site-functions
zshcompdir ?= ${ZSHCOMPDIR}

INSTALL ?= install
INSTALL_DATA ?= ${INSTALL} -m 0644
INSTALL_PROGRAM ?= ${INSTALL} -m 0755

MANPAGES ::= $(shell find share/man/* -type f | grep '/pass-${EXT}.*\.1$$' | sort)
_manpages ::= $(patsubst share/man/%.1, ${DESTDIR}${mandir}/%.1, ${MANPAGES})

all:
	@echo 'pass-${EXT} is a shell script and does not need compilation, it can be simply executed.'
	@echo 'To install it try "make install" instead.'

install_share: install-man
	${INSTALL_DATA} -D share/bash-completion/completions/pass-${EXT} '${DESTDIR}${bashcompdir}/pass-${EXT}'
	${INSTALL_DATA} -D share/zsh/site-functions/_pass-${EXT} '${DESTDIR}${zshcompdir}/_pass-${EXT}'

install-man: ${_manpages};

${_manpages}: ${DESTDIR}${mandir}/%.1: share/man/%.1 Makefile
	$(info	INSTALL		$@)
	${INSTALL_DATA} -D -T $< $@

install: install_share
	${INSTALL_PROGRAM} -D ${EXT}.bash '${DESTDIR}${SYSTEM_EXTENSION_DIR}/${EXT}.bash'
	@echo 'pass-${EXT} is installed successfully'

COVERAGE ?= true
TMP ?= /tmp/tests/pass-${EXT}
PASS_TEST_OPTS ?= --verbose --immediate --root=/tmp/sharness
T ::= $(sort $(wildcard tests/*.sh))
export COVERAGE TMP
tests: ${T}
	tests/results
${T}:
	$@ ${PASS_TEST_OPTS}

lint:
	shellcheck --shell=bash ${EXT}.bash tests/commons tests/results tests/xclip tests/fake-* tests/*.sh

check: lint tests;

.PHONY: nothing
nothing:;

.PHONY: install install_share install-man tests ${T} lint check
