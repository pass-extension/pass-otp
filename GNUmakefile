
SHELL       ::= bash
.SHELLFLAGS ::= -Eeuo pipefail -c

MAKEFLAGS += --no-builtin-rules
MAKEFLAGS += --silent
MAKEFLAGS += --warn-undefined-variables

EXT ?= otp

builddir ?= .tmp

SHFMTFLAGS ?=

DESTDIR ?=

DATAROOTDIR_ ::= share
MANDIR_ ::= ${DATAROOTDIR_}/man
BASHCOMPDIR_ ::= ${DATAROOTDIR_}/bash-completion/completions
ZSHCOMPDIR_ ::= ${DATAROOTDIR_}/zsh/site-functions

ifdef PREFIX
 $(warning 'PREFIX' is a deprecated alias for 'prefix'.)
endif
ifdef LIBDIR
 $(warning 'LIBDIR' is a deprecated alias for 'libdir'.)
endif
ifdef MANDIR
 $(warning 'MANDIR' is a deprecated alias for 'mandir'.)
endif
ifdef BASHCOMPDIR
 $(warning 'BASHCOMPDIR' is a deprecated alias for 'bashcompdir'.)
endif
ifdef ZSHCOMPDIR
 $(warning 'ZSHCOMPDIR' is a deprecated alias for 'zshcompdir'.)
endif

PREFIX ?= /usr/local
prefix ?= ${PREFIX}
LIBDIR ?= ${prefix}/lib
libdir ?= ${LIBDIR}
# $libexecdir should be $exec_prefix/libexec, but pass(1) uses $libdir.
libexecdir ?= ${libdir}
datarootdir ?= ${prefix}/share
MANDIR ?= ${datarootdir}/man
mandir ?= ${MANDIR}
SYSTEM_EXTENSION_DIR ?= ${libexecdir}/password-store/extensions
BASHCOMPDIR ?= ${datarootdir}/bash-completion/completions
bashcompdir ?= ${BASHCOMPDIR}
ZSHCOMPDIR ?= ${datarootdir}/zsh/site-functions
zshcompdir ?= ${ZSHCOMPDIR}

INSTALL ?= install
INSTALL_DATA ?= ${INSTALL} -m 0644
INSTALL_PROGRAM ?= ${INSTALL} -m 0755

MANPAGES ::= $(shell find ${MANDIR_}/* -type f | grep '/pass-${EXT}.*\.1$$' | sort)
_manpages ::= $(patsubst ${MANDIR_}/%.1, ${DESTDIR}${mandir}/%.1, ${MANPAGES})

BASHCOMP ::= $(shell find ${BASHCOMPDIR_}/ | grep '/pass-${EXT}' | sort)
_bashcomp ::= $(patsubst ${BASHCOMPDIR_}/%, ${DESTDIR}${bashcompdir}/%, ${BASHCOMP})

ZSHCOMP ::= $(shell find ${ZSHCOMPDIR_}/ | grep '/_pass-${EXT}' | sort)
_zshcomp ::= $(patsubst ${ZSHCOMPDIR_}/%, ${DESTDIR}${zshcompdir}/%, ${ZSHCOMP})

LIBEXEC ::= ${EXT}.bash
_libexec ::= ${DESTDIR}${SYSTEM_EXTENSION_DIR}/${EXT}.bash

.PHONY: all
all:
	@echo 'pass-${EXT} is a shell script and does not need compilation, it can be simply executed.'
	@echo 'To install it try "make install" instead.'

.SECONDEXPANSION:

.PHONY: install_share
install_share: install-share
	$(warning 'install_share' is a deprecated alias for 'install-share'.)

.PHONY: install-share
install-share: install-man ${_bashcomp} ${_zshcomp};

${_bashcomp}: ${DESTDIR}${bashcompdir}/%: ${BASHCOMPDIR_}/% GNUmakefile
	$(info  INSTALL         $@)
	${INSTALL_DATA} -D -T $< $@

${_zshcomp}: ${DESTDIR}${zshcompdir}/%: ${ZSHCOMPDIR_}/% GNUmakefile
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
install: install-share install-libexec
	@echo 'pass-${EXT} is installed successfully'

BUILDTMPDIR ::= $(shell mktemp --tmpdir -u 'tests.pass-${EXT}.XXXXXXXXXX')
TMP ?= ${BUILDTMPDIR}/tests
COVERAGE ?= true
PASS_TEST_OPTS ?= --verbose --immediate --root=${BUILDTMPDIR}/sharness
T ::= $(sort $(wildcard tests/*.sh))
_T ::= $(patsubst %, test-%, ${T})
export COVERAGE TMP

.PHONY: tests
tests: ${_T}
	tests/results

.PHONY: ${_T}
${_T}: test-%: % | ${TMP}/ ${BUILDTMPDIR}/sharness/
	$< ${PASS_TEST_OPTS}

SHELL_FILES ::= $(sort $(wildcard ${EXT}.bash tests/commons tests/extension tests/results tests/xclip tests/fake-* tests/*.sh))
_LINT_SHELLCHECK ::= $(patsubst %, ${builddir}/%.lint-shellcheck.touch, ${SHELL_FILES})
_LINT_SHFMT ::= $(patsubst %, ${builddir}/%.lint-shfmt.touch, ${SHELL_FILES})

${_LINT_SHELLCHECK}: ${builddir}/%.lint-shellcheck.touch: % GNUmakefile | $${@D}/
	$(info SHELLCHECK	$@)
	shellcheck --shell=bash $<
	touch $@

${_LINT_SHFMT}: ${builddir}/%.lint-shfmt.touch: % GNUmakefile | $${@D}/
	$(info SHFMT		$@)
	shfmt --language-dialect=bash -d ${SHFMTFLAGS} $< >&2
	touch $@

.PHONY: lint-shellcheck
lint-shellcheck: ${_LINT_SHELLCHECK};

.PHONY: lint
lint: lint-shellcheck lint-shfmt;

.PHONY: lint-shfmt
lint-shfmt: ${_LINT_SHFMT};

.PHONY: check
check: lint tests;

%/:
	$(info MKDIR		$@)
	mkdir -p $@

distdir ?= .dist

DISTVERSION ::= $(shell cat ${EXT}.bash | sed -n 's/^.*EXTENSION_VERSION="\(.*\)"$$/\1/p')
DISTNAME ?= pass-${EXT}-${DISTVERSION}
DISTFILE ::= ${DISTNAME}.tar.gz
_DISTFILE ::= ${distdir}/${DISTFILE}

.PHONY: dist
dist: dist-sign;

.PHONY: dist-tar
dist-tar: ${_DISTFILE};

${_DISTFILE}: %.tar.gz: GNUmakefile | $${@D}/
	$(info GIT-ARCHIVE	$@)
	git archive --format=tar.gz --prefix='${DISTNAME}/' 'v${DISTVERSION}' >$@

GPGKEY ?= 06A26D531D56C42D66805049C5469996F0DF68EC

.PHONY: dist-sign
dist-sign: ${_DISTFILE}.asc;

${_DISTFILE}.asc: %.asc: % GNUmakefile | $${@D}/
	$(info GPG		$@)
	gpg --detach-sign --armor --default-key=${GPGKEY} $<
	gpg --verify $@

REPO ?= pass-extension/pass-${EXT}

.PHONY: dist-push
dist-push: ${_DISTFILE}.asc ${_DISTFILE}
	$(info GH-RELEASE	v${DISTVERSION})
	gpg --verify $<
	gh release create 'v${DISTVERSION}' --repo='${REPO}' --verify-tag --notes-from-tag
	gh release upload 'v${DISTVERSION}' --repo='${REPO}' $^

version-bump-major: VERSION_BUMP ::= $(shell echo ${DISTVERSION} | awk -F. '{ print $$1 + 1 "." $$2     "." $$3     }')
version-bump-minor: VERSION_BUMP ::= $(shell echo ${DISTVERSION} | awk -F. '{ print $$1     "." $$2 + 1 "." $$3     }')
version-bump-patch: VERSION_BUMP ::= $(shell echo ${DISTVERSION} | awk -F. '{ print $$1     "." $$2     "." $$3 + 1 }')

.PHONY: version-bump-major version-bump-minor version-bump-patch
version-bump-major version-bump-minor version-bump-patch:
	$(info VERSION		${VERSION_BUMP})
	git describe --dirty | grep -v dirty >/dev/null
	sed -i '/EXTENSION_VERSION=/s/=.*/="${VERSION_BUMP}"/' ${LIBEXEC}
	git add ${LIBEXEC}
	git commit --gpg-sign='${GPGKEY}' -s -m 'Release pass-${EXT} v${VERSION_BUMP}'
	git tag -s --local-user='${GPGKEY}' -m 'pass-${EXT}-v${VERSION_BUMP}' 'v${VERSION_BUMP}'

.PHONY: version-push
version-push:
	$(info GIT-PUSH	'v${DISTVERSION}')
	git push origin main
	git push origin 'v${DISTVERSION}'

.PHONY: release-major release-minor release-patch
release-major release-minor release-patch: release-%: lint check
	${MAKE} version-bump-$*
	${MAKE} dist
	${MAKE} version-push
	${MAKE} dist-push

.PHONY: nothing
nothing:;

.PHONY: fmt
fmt: lint-shfmt;

GNUmakefile::;

.DELETE_ON_ERROR:
