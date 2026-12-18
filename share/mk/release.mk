ifndef MAKEFILEDIR_RELEASE_MK_INCLUDED
MAKEFILEDIR_RELEASE_MK_INCLUDED ::= 1


.PHONY: release-major release-minor release-patch
release-major release-minor release-patch: release-%: lint check
	${MAKE} version-bump-$*
	${MAKE} dist
	${MAKE} version-push
	${MAKE} dist-push


endif  # include guard
