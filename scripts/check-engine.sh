#!/bin/sh
set -eu

cd "$(dirname "$0")/../engine"
export FPM_FC="${FPM_FC:-gfortran}"
export FPM_FFLAGS="${FPM_FFLAGS:+$FPM_FFLAGS }-std=f2018"

fpm build
fpm run
fpm test
