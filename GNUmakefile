
SHELL       ::= bash
.SHELLFLAGS ::= -Eeuo pipefail -c

MAKEFLAGS += --silent
MAKEFLAGS += --warn-undefined-variables

EXT ?= otp

DESTDIR ?=

DATAROOTDIR_ ::= share
MANDIR_ ::= ${DATAROOTDIR_}/man

PREFIX ?= /usr/local
prefix ?= ${PREFIX}
LIBDIR ?= ${prefix}/lib
libdir ?= ${LIBDIR}
# $libexecdir should be $exec_prefix/libexec, but pass(1) uses $libdir.
libexecdir ?= ${libdir}
MANDIR ?= ${prefix}/${MANDIR_}
mandir ?= ${MANDIR}
SYSTEM_EXTENSION_DIR ?= ${libexecdir}/password-store/extensions
BASHCOMPDIR ?= ${prefix}/${DATAROOTDIR_}/bash-completion/completions
bashcompdir ?= ${BASHCOMPDIR}
ZSHCOMPDIR ?= ${prefix}/${DATAROOTDIR_}/zsh/site-functions
zshcompdir ?= ${ZSHCOMPDIR}

INSTALL ?= install
INSTALL_DATA ?= ${INSTALL} -m 0644
INSTALL_PROGRAM ?= ${INSTALL} -m 0755

MANPAGES ::= $(shell find ${MANDIR_}/* -type f | grep '/pass-${EXT}.*\.1$$' | sort)
_manpages ::= $(patsubst ${MANDIR_}/%.1, ${DESTDIR}${mandir}/%.1, ${MANPAGES})

BASHCOMP ::= $(shell find ${DATAROOTDIR_}/bash-completion/completions/ | grep '/pass-${EXT}' | sort)
_bashcomp ::= $(patsubst ${DATAROOTDIR_}/bash-completion/completions/%, ${DESTDIR}${bashcompdir}/%, ${BASHCOMP})

ZSHCOMP ::= $(shell find ${DATAROOTDIR_}/zsh/site-functions/ | grep '/_pass-${EXT}' | sort)
_zshcomp ::= $(patsubst ${DATAROOTDIR_}/zsh/site-functions/%, ${DESTDIR}${zshcompdir}/%, ${ZSHCOMP})

LIBEXEC ::= ${EXT}.bash
_libexec ::= ${DESTDIR}${SYSTEM_EXTENSION_DIR}/${EXT}.bash

.PHONY: all
all:
	@echo 'pass-${EXT} is a shell script and does not need compilation, it can be simply executed.'
	@echo 'To install it try "make install" instead.'

.PHONY: install_share
install_share: install-man ${_bashcomp} ${_zshcomp};

${_bashcomp}: ${DESTDIR}${bashcompdir}/%: ${DATAROOTDIR_}/bash-completion/completions/% GNUmakefile
	$(info  INSTALL         $@)
	${INSTALL_DATA} -D -T $< $@

${_zshcomp}: ${DESTDIR}${zshcompdir}/%: ${DATAROOTDIR_}/zsh/site-functions/% GNUmakefile
	$(info  INSTALL         $@)
	${INSTALL_DATA} -D -T $< $@

.PHONY: install-man
install-man: ${_manpages};

${_manpages}: ${DESTDIR}${mandir}/%.1: ${MANDIR_}/%.1 GNUmakefile
	$(info	INSTALL		$@)
	${INSTALL_DATA} -D -T $< $@

.PHONY: install-libexec
install-libexec: ${_libexec};

${_libexec}: ${LIBEXEC} GNUmakefile
	$(info  INSTALL         $@)
	${INSTALL_PROGRAM} -D -T $< $@

.PHONY: install
install: install_share install-libexec
	@echo 'pass-${EXT} is installed successfully'

COVERAGE ?= true
TMP ?= /tmp/tests/pass-${EXT}
PASS_TEST_OPTS ?= --verbose --immediate --root=/tmp/sharness
T ::= $(sort $(wildcard tests/*.sh))
export COVERAGE TMP

.PHONY: tests
tests: ${T}
	tests/results

.PHONY: ${T}
${T}:
	$@ ${PASS_TEST_OPTS}

SHELL_FILES ::= ${EXT}.bash tests/commons tests/extension tests/results tests/xclip tests/fake-* tests/*.sh

.PHONY: lint
lint:
	shellcheck --shell=bash ${SHELL_FILES}

.PHONY: fmt
fmt:
	shfmt --language-dialect bash -d ${SHELL_FILES}

.PHONY: check
check: lint tests;

.PHONY: nothing
nothing:;
