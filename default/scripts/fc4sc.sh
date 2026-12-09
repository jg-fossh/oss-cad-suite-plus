#!/usr/bin/env bash

cd fc4sc
mkdir -p ${OUTPUT_DIR}${INSTALL_PREFIX}/include/fc4sc
cp -r includes/* ${OUTPUT_DIR}${INSTALL_PREFIX}/include/fc4sc/