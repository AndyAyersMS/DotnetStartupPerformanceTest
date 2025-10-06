#!/bin/bash

# uname -r
# ldd --version | grep libc
 # dotnet --info

# cat /etc/os-release

# echo ==== $1 ====

# perf --version

# perf stat pwd

# sysctl -w kernel.perf_event_paranoid=1
# sysctl -w kernel.kptr_restrict=0

# DOTNET_PerfMapEnabled=2 DOTNET_PerfMapStubGranularity=2 perf record -F 999 -g /usr/local/bin/aws-lambda-rie ./bootstrap

cat ./bootstrap

perf stat -d -- /usr/local/bin/aws-lambda-rie ./bootstrap

echo ALLDONE

# ls -l perf.data

# perf inject
# perf archive

# ls -l perf.data*

# mkdir /andy/lam
# cp perf.data* /andy/lam

# perf report --stdio > /andy/lam/perf.out
