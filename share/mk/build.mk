ifndef MAKEFILEDIR_BUILD_MK_INCLUDED
MAKEFILEDIR_BUILD_MK_INCLUDED ::= 1


include ${MAKEFILEDIR_}/configure.mk


%/:
	$(info MKDIR		$@)
	mkdir -p $@


endif  # include guard
