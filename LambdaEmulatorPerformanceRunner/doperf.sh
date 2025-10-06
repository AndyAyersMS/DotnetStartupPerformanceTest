#!/bin/bash

perf --version

DOTNET_PerfMapEnabled=2 DOTNET_PerfMapStubGranularity=2 perf record -F 999 -g /usr/local/bin/aws-lambda-rie ./bootstrap

perf inject
perf archive

mkdir /andya/$1
cp perf.data* /andya/$1

perf report --stdio > /andy/$1/perf.out
