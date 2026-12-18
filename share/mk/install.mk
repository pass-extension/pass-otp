ifndef MAKEFILEDIR_INSTALL_MK_INCLUDED
MAKEFILEDIR_INSTALL_MK_INCLUDED ::= 1


include ${MAKEFILEDIR_}/configure.mk


${_bashcomp}: ${DESTDIR}${bashcompdir}/%: ${BASHCOMPDIR_}/% ${MK}
	$(info  INSTALL         $@)
	${INSTALL_DATA} -D -T $< $@

${_zshcomp}: ${DESTDIR}${zshcompdir}/%: ${ZSHCOMPDIR_}/% ${MK}
	$(info  INSTALL         $@)
	${INSTALL_DATA} -D -T $< $@

${_manpages}: ${DESTDIR}${mandir}/%.1: ${MANDIR_}/%.1 ${MK}
	$(info	INSTALL		$@)
	${INSTALL_DATA} -D -T $< $@

${_libexec}: ${LIBEXEC} ${MK}
	$(info  INSTALL         $@)
	${INSTALL_PROGRAM} -D -T $< $@


.PHONY: install-share
install-share: install-man ${_bashcomp} ${_zshcomp};

.PHONY: install-man
install-man: ${_manpages};

.PHONY: install-libexec
install-libexec: ${_libexec};

.PHONY: install
install: install-share install-libexec
	@echo 'pass-${EXT} is installed successfully'

.PHONY: install_share
install_share: install-share
	$(warning 'install_share' is a deprecated alias for 'install-share'.)


endif  # include guard
