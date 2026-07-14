#!/bin/bash

export EPICS_CA_MAX_ARRAY_BYTES=1000000
export LD_LIBRARY_PATH=/usr/local/epicsV4/masarService/cpp/lib/linux-x86_64:/usr/local/epicsV4/normativeTypesCPP/lib/linux-x86_64:/usr/local/epicsV4/pvAccessCPP/lib/linux-x86_64:/usr/local/epicsV4/pvDataCPP/lib/linux-x86_64:/usr/local/epicsV3/base-3.14.12.3/lib/linux-x86_64:/home/cramesar/miniconda3/lib:$LD_LIBRARY_PATH
export MASAR_SQLITE_DB=/usr/local/masardb/masar.db
export PYTHONPATH=/usr/local/epicsV4/masarService/python:/usr/local/epicsV4/masarService/cpp/src/python
export EPICS_PVA_ADDR_LIST="127.0.0.1"

/usr/local/epicsV4/masarService/cpp/bin/linux-x86_64/masarServiceRun 
