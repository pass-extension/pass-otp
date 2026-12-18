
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

include ${MAKEFILEDIR_}/lint.mk
include ${MAKEFILEDIR_}/install.mk
include ${MAKEFILEDIR_}/version.mk


T ::= $(sort $(wildcard tests/*.sh))
_T ::= $(patsubst %, test-%, ${T})
export COVERAGE TMP

.PHONY: tests
tests: ${_T}
	tests/results

.PHONY: ${_T}
${_T}: test-%: % | ${TMP}/ ${BUILDTMPDIR}/sharness/
	$< ${PASS_TEST_OPTS}

.PHONY: check
check: lint tests;

%/:
	$(info MKDIR		$@)
	mkdir -p $@

DISTFILE ::= ${DISTNAME}.tar.gz
_DISTFILE ::= ${distdir}/${DISTFILE}

.PHONY: dist
dist: dist-sign;

.PHONY: dist-tar
dist-tar: ${_DISTFILE};

${_DISTFILE}: %.tar.gz: ${MK} | $${@D}/
	$(info GIT-ARCHIVE	$@)
	git archive --format=tar.gz --prefix='${DISTNAME}/' 'v${DISTVERSION}' >$@

.PHONY: dist-sign
dist-sign: ${_DISTFILE}.asc;

${_DISTFILE}.asc: %.asc: % ${MK} | $${@D}/
	$(info GPG		$@)
	gpg --detach-sign --armor --default-key=${GPGKEY} $<
	gpg --verify $@

.PHONY: dist-push
dist-push: ${_DISTFILE}.asc ${_DISTFILE}
	$(info GH-RELEASE	v${DISTVERSION})
	gpg --verify $<
	gh release create 'v${DISTVERSION}' --repo='${REPO}' --verify-tag --notes-from-tag
	gh release upload 'v${DISTVERSION}' --repo='${REPO}' $^

.PHONY: release-major release-minor release-patch
release-major release-minor release-patch: release-%: lint check
	${MAKE} version-bump-$*
	${MAKE} dist
	${MAKE} version-push
	${MAKE} dist-push

.PHONY: nothing
nothing:;

${MK}::;

.DELETE_ON_ERROR:
