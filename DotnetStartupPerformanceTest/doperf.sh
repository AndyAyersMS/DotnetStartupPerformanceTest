#!/bin/bash

uname -r
ldd --version
dotnet --info

cat /etc/os-release

# jit dumps only ?

# export DOTNET_PerfMapEnabled=2
# echo 0 > /proc/sys/kernel/kptr_restrict

PERF=/andy/usr/local/bin/perf

cp /andy/home/andya/bugs/r120288/sym8/lib*.so.dbg /usr/share/dotnet/shared/Microsoft.NETCore.App/8.0.20/
cp /andy/home/andya/bugs/r120288/sym10/lib*.so.dbg /usr/share/dotnet/shared/Microsoft.NETCore.App/10.0.0-rc.1.25451.107

ls -l /usr/share/dotnet/shared/Microsoft.NETCore.App/8.0.20/libcoreclr*.*
ls -l /usr/share/dotnet/shared/Microsoft.NETCore.App/10.0.0-rc.1.25451.107/libcoreclr*.*

# ${PERF} buildid-cache -a /andy/home/andya/bugs/r120288/sym8/libcoreclr.so.dbg
# ${PERF} buildid-cache -a /andy/home/andya/bugs/r120288/sym10/libcoreclr.so.dbg

# export DOTNET_PerfMapEnabled=2

echo ====== NET 8 ======

hyperfine -r 100 ./bin/Release/net8.0/publish/DotnetStartupPerformanceTest

# ${PERF} sched record -- hyperfine -r 10 ./bin/Release/net8.0/publish/DotnetStartupPerformanceTest

# # echo ====== NET 8 LIST ======
# # ${PERF} buildid-list

# # echo ====== NET 8 CACHE =====
# # ${PERF} buildid-cache -l
# # ${PERF} inject 
# ${PERF} sched latency > /andy/home/andya/bugs/r120288/perf-8-latency.txt

echo ====== NET 9 ======

hyperfine -r 100 ./bin/Release/net9.0/publish/DotnetStartupPerformanceTest

echo ====== NET 10 ======

hyperfine -r 100 ./bin/Release/net10.0/publish/DotnetStartupPerformanceTest

# ${PERF} sched record -- hyperfine -r 10 ./bin/Release/net10.0/publish/DotnetStartupPerformanceTest
# # ${PERF}inject 

# # echo ====== NET 10 LIST ======
# # ${PERF} buildid-list

# # echo ====== NET 10 CACHE ======
# # ${PERF} buildid-cache -l

# # --symfs=/andy/home/andya/bugs/r120288/sym10 

# ${PERF} sched latency > /andy/home/andya/bugs/r120288/perf-10-latency.txt


