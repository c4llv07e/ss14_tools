#!/bin/sh
set -eu

if [ "${#}" -le 0 ]; then
    echo "Usage: ${0} <installation-path>" >&2
    exit 1
fi
install_path="${1}"
if [ ! -d "${install_path}" ]; then
    echo "Error, ${install_path} is not a directory!" >&2
    exit 1
fi

cp --update=none scripts/build.sh ${install_path}
cp --update=none scripts/diff_nmpv ${install_path}
cp --update=none scripts/rc ${install_path}
cp --update=none scripts/rg ${install_path}
cp --update=none scripts/rs ${install_path}
cp --update=none scripts/test_build.sh ${install_path}
