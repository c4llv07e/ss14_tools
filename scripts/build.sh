#!/usr/bin/sh

ARGS=""

# ONLY_ERRORS="--consoleloggerparameters:ErrorsOnly"

ARGS="${ARGS} ${ONLY_ERRORS}"

CONFIGURATION="${CONFIGURATION:-Debug}"

MSBUILDDISABLENODEREUSE=1 exec virt dotnet build --configuration "${CONFIGURATION}" --detailedSummary:False --maxCpuCount:11 --disable-build-servers ${ARGS} --verbosity q --nologo ${@}
