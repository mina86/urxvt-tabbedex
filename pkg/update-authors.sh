#!/bin/sh

set -eu

if ! [ -f AUTHORS ]; then
	echo 'AUTHORS: no such file'
	echo 'Run in root of the repository'
	exit 1
fi >&2

exec 3>AUTHORS
echo Original urxvt tabbed extension authors >&3
(
	echo '      1 Alexey Semenko <asemenko@gmail.com>'
	git log --format='%an <%ae>' | sed '
		s/^Michal Nazarewicz/Michał Nazarewicz/
		s/^jpkotta@shannon <jpkotta@shannon>$/jpkotta/
	' | sort | uniq -c
) | LC_COLLATE=C sort -k1,1nr -k2f | sed 's/^ *[0-9][0-9]*  *//' >&3
