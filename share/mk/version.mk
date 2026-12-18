ifndef MAKEFILEDIR_VERSION_MK_INCLUDED
MAKEFILEDIR_VERSION_MK_INCLUDED ::= 1


include ${MAKEFILEDIR_}/configure.mk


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


endif  # include guard
