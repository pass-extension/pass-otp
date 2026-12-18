ifndef MAKEFILEDIR_CONFIGURE_MK_INCLUDED
MAKEFILEDIR_CONFIGURE_MK_INCLUDED ::= 1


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

BUILDTMPDIR ::= $(shell mktemp --tmpdir -u 'tests.pass-${EXT}.XXXXXXXXXX')
TMP ?= ${BUILDTMPDIR}/tests
COVERAGE ?= true
PASS_TEST_OPTS ?= --verbose --immediate --root=${BUILDTMPDIR}/sharness

SHELL_FILES ::= $(sort $(wildcard ${EXT}.bash tests/commons tests/extension tests/results tests/xclip tests/fake-* tests/*.sh))

distdir ?= .dist

DISTVERSION ::= $(shell cat ${EXT}.bash | sed -n 's/^.*EXTENSION_VERSION="\(.*\)"$$/\1/p')
DISTNAME ?= pass-${EXT}-${DISTVERSION}

GPGKEY ?= 06A26D531D56C42D66805049C5469996F0DF68EC

REPO ?= pass-extension/pass-${EXT}


endif  # include guard
