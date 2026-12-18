ifndef MAKEFILEDIR_CHECK_MK_INCLUDED
MAKEFILEDIR_CHECK_MK_INCLUDED ::= 1


include ${MAKEFILEDIR_}/configure.mk


T ::= $(sort $(wildcard tests/*.sh))
_T ::= $(patsubst %, test-%, ${T})


export COVERAGE TMP


.PHONY: ${_T}
${_T}: test-%: % | ${TMP}/ ${BUILDTMPDIR}/sharness/
	$< ${PASS_TEST_OPTS}

.PHONY: tests
tests: ${_T}
	tests/results

.PHONY: check
check: lint tests;


endif  # include guard
