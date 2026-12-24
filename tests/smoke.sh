#!/usr/bin/env sh
set -eu
make -s build
test -x "./wuniq"
echo "PASS: wuniq builds and is executable"
