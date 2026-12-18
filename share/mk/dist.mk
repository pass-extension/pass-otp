ifndef MAKEFILEDIR_DIST_MK_INCLUDED
MAKEFILEDIR_DIST_MK_INCLUDED ::= 1


include ${MAKEFILEDIR_}/configure.mk


DISTFILE ::= ${DISTNAME}.tar.gz
_DISTFILE ::= ${distdir}/${DISTFILE}


${_DISTFILE}: %.tar.gz: ${MK} | $${@D}/
	$(info GIT-ARCHIVE	$@)
	git archive --format=tar.gz --prefix='${DISTNAME}/' 'v${DISTVERSION}' >$@

${_DISTFILE}.asc: %.asc: % ${MK} | $${@D}/
	$(info GPG		$@)
	gpg --detach-sign --armor --default-key=${GPGKEY} $<
	gpg --verify $@


.PHONY: dist-tar
dist-tar: ${_DISTFILE};

.PHONY: dist-sign
dist-sign: ${_DISTFILE}.asc;

.PHONY: dist
dist: dist-sign;

.PHONY: dist-push
dist-push: ${_DISTFILE}.asc ${_DISTFILE}
	$(info GH-RELEASE	v${DISTVERSION})
	gpg --verify $<
	gh release create 'v${DISTVERSION}' --repo='${REPO}' --verify-tag --notes-from-tag
	gh release upload 'v${DISTVERSION}' --repo='${REPO}' $^


endif  # include guard
