#!/usr/bin/env bash

WRAP_DIR="/work/_builds/linux-x64/crave"

cat <<'EOF' > "${WRAP_DIR}/gcc-c11"
#!/usr/bin/env bash
exec /usr/bin/x86_64-linux-gnu-gcc -std=gnu11 -Wno-incompatible-pointer-types -Wno-implicit-function-declaration "$@"
EOF
chmod +x "${WRAP_DIR}/gcc-c11"

cat <<'EOF' > "${WRAP_DIR}/gxx-compat"
#!/usr/bin/env bash
exec /usr/bin/x86_64-linux-gnu-g++ -include cstdint -Wno-template-body -fpermissive "$@"
EOF
chmod +x "${WRAP_DIR}/gxx-compat"

cd crave

# Import Threads::Threads right after project(...) enables C/CXX
sed -i '/^project(/a find_package(Threads REQUIRED)' CMakeLists.txt

# Force CraveDeps.cmake to skip building uvm_systemc_ext and use prebuilt uvm-systemc
sed -i 's/if(UVM_SystemC_FOUND AND TARGET UVM::uvm-systemc)/if(TRUE)\n        set(UVM_SystemC_INCLUDE_DIRS "$ENV{UVM_SYSTEMC_HOME}\/include" CACHE PATH "" FORCE)\n        set(UVM_SystemC_LIBRARY "$ENV{UVM_SYSTEMC_HOME}\/lib\/libuvm-systemc.so" CACHE FILEPATH "" FORCE)\n        set(UVM_SystemC_LIBRARIES "${UVM_SystemC_LIBRARY}" CACHE STRING "" FORCE)\n        add_library(UVM::uvm-systemc UNKNOWN IMPORTED)\n        set_target_properties(UVM::uvm-systemc PROPERTIES IMPORTED_LOCATION "${UVM_SystemC_LIBRARY}" INTERFACE_INCLUDE_DIRECTORIES "${UVM_SystemC_INCLUDE_DIRS}")/g' cmake/CraveDeps.cmake

mkdir -p build && cd build

export PYTHON=python3
export CC="${WRAP_DIR}/gcc-c11"
export CXX="${WRAP_DIR}/gxx-compat"
export SYSTEMC_HOME=/work/_outputs/linux-x64/systemc${INSTALL_PREFIX}
export UVM_SYSTEMC_HOME=/work/_outputs/linux-x64/uvm-systemc${INSTALL_PREFIX}

cmake .. \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CXX_STANDARD=17 \
    -DCMAKE_C_COMPILER="${WRAP_DIR}/gcc-c11" \
    -DCMAKE_CXX_COMPILER="${WRAP_DIR}/gxx-compat" \
    -DPYTHON_EXECUTABLE=/usr/bin/python3 \
    -DFETCH_BOOST=ON \
    -DFETCH_METASMT=ON \
    -DmetaSMT_USE_CVC4=OFF \
    -DCRAVE_BUILD_JOBS=${NPROC} \
    -DCMAKE_INSTALL_PREFIX=${OUTPUT_DIR}${INSTALL_PREFIX} \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_PREFIX_PATH="${SYSTEMC_HOME};${UVM_SYSTEMC_HOME}" \
    -DSystemCLanguage_DIR="${SYSTEMC_HOME}/lib/cmake/SystemCLanguage"

make -j${NPROC}
make install
