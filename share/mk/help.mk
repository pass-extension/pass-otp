ifndef MAKEFILEDIR_HELP_MK_INCLUDED
MAKEFILEDIR_HELP_MK_INCLUDED ::= 1


.PHONY: help-list-targets
help-list-targets:
	${MAKE} -p -n nothing \
	| grep '^\.PHONY:' \
	| tr ' ' '\n' \
	| grep -v '^\.PHONY:' \
	| sort



endif  # include guard
