#!/bin/bash
set -e
SRC_DIR=/usr/local/epicsV4/masarService/cpp/src/python
OUT_DIR=$SRC_DIR

PYTHON_INC=$(python3.13-config --includes)
PYTHON_LIB=$(python3.13-config --ldflags)

EPICS_BASE=/usr/local/epicsV3/base-3.14.12.3
PVDATA=/usr/local/epicsV4/pvDataCPP
PVACCESS=/usr/local/epicsV4/pvAccessCPP
NTYPES=/usr/local/epicsV4/normativeTypesCPP
PVCOMMON=/usr/local/epicsV4/pvCommonCPP
MASAR=/usr/local/epicsV4/masarService

INCLUDES="-I$MASAR/cpp/src/client -I$MASAR/cpp/include -I$PVDATA/include -I$PVACCESS/include -I$NTYPES/include -I$PVCOMMON/include -I$PVCOMMON/include/boost -I$EPICS_BASE/include -I$EPICS_BASE/include/compilerExtensions -I$EPICS_BASE/include/os/Linux"

LIBS_DIRS="-L$MASAR/cpp/lib/linux-x86_64 -L$PVDATA/lib/linux-x86_64 -L$PVACCESS/lib/linux-x86_64 -L$NTYPES/lib/linux-x86_64 -L$PVCOMMON/lib/linux-x86_64 -L$EPICS_BASE/lib/linux-x86_64"

CXXFLAGS="-fPIC -std=c++11 -D_GLIBCXX_USE_CXX11_ABI=0 -D_POSIX_C_SOURCE=199506L -D_XOPEN_SOURCE=500 -D_DEFAULT_SOURCE $INCLUDES $PYTHON_INC"

LIBS="-lgather -lnt -lpvAccess -lpvData -lCom $PYTHON_LIB"

CPPS="alarmPy.cpp channelRPCPy.cpp gatherV3DataPy.cpp ntnameValuePy.cpp nttablePy.cpp timeStampPy.cpp"

for cpp in $CPPS; do
    basename="${cpp%.cpp}"
    echo "Building $basename.so ..."
    g++ -shared $CXXFLAGS -o "$OUT_DIR/$basename.so" "$SRC_DIR/$cpp" $LIBS_DIRS $LIBS
done

echo "All done."
