#!/bin/bash

set -ex

trap "rm -f $2" ERR

B="$(dirname "$1")/"

cat "$1" | {
    # github doesn't like "file:" links
    sed "s|\[\[file:|[[$B|g"
} > "$2"
