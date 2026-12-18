ifndef MAKEFILEDIR_LINT_MK_INCLUDED
MAKEFILEDIR_LINT_MK_INCLUDED ::= 1


include ${MAKEFILEDIR_}/configure.mk


_LINT_SHELLCHECK ::= $(patsubst %, ${builddir}/%.lint-shellcheck.touch, ${SHELL_FILES})
_LINT_SHFMT ::= $(patsubst %, ${builddir}/%.lint-shfmt.touch, ${SHELL_FILES})


${_LINT_SHELLCHECK}: ${builddir}/%.lint-shellcheck.touch: % ${MK} | $${@D}/
	$(info SHELLCHECK	$@)
	shellcheck --shell=bash $<
	touch $@

${_LINT_SHFMT}: ${builddir}/%.lint-shfmt.touch: % ${MK} | $${@D}/
	$(info SHFMT		$@)
	shfmt --language-dialect=bash -d ${SHFMTFLAGS} $< >&2
	touch $@


.PHONY: lint-shellcheck
lint-shellcheck: ${_LINT_SHELLCHECK};

.PHONY: lint-shfmt
lint-shfmt: ${_LINT_SHFMT};

.PHONY: lint
lint: lint-shellcheck lint-shfmt;

.PHONY: fmt
fmt: lint-shfmt;


endif  # include guard
