ARG TARGET_FRAMEWORK

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG TARGET_FRAMEWORK
WORKDIR /src
COPY *.csproj .
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -f ${TARGET_FRAMEWORK} --self-contained true -r linux-x64 -o /var/task
COPY ./patch-${TARGET_FRAMEWORK}/* /var/task

RUN ls -l libcoreclr.so System.Private.CoreLib.dll

FROM public.ecr.aws/lambda/provided:al2023
WORKDIR /var/task
COPY --from=build /var/task .

# CMD ./script.sh

ENTRYPOINT ["/usr/local/bin/aws-lambda-rie", "./bootstrap"]

# ENTRYPOINT  ["ls", "-l", "libcoreclr.so"]
