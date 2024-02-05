#!/bin/bash

i4f::what_this_does_is_obvious(){
	if [[ "$1" -eq 4 ]]; then
		echo "foo!"
	fi
}
i4f::what_this_does_is_obvious "$@"
