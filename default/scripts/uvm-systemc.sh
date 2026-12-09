#!/usr/bin/env bash

cd uvm-systemc
autoreconf -fi || true
mkdir -p objdir && cd objdir
../configure \
    --prefix=${INSTALL_PREFIX} \
    --with-systemc=${OUTPUT_DIR}/../systemc${INSTALL_PREFIX} \
    --with-arch-suffix="" \
    --with-layout=unix
make -j${NPROC}
make DESTDIR=${OUTPUT_DIR} install