#!/bin/bash

set -ex

trap "rm -f $2" ERR

B="$(dirname "$1")/"

cat "$1" | \
    sed \
        -e "s|\[\[file:|[[$B|g" \
        -e "s|^#+RESULTS:|/RESULTS:/\n|g" \
    > "$2"
