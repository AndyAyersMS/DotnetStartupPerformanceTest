ARG TARGET_FRAMEWORK

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG TARGET_FRAMEWORK
WORKDIR /src
COPY *.csproj .
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -f ${TARGET_FRAMEWORK} --self-contained true -r linux-x64 -o /var/task
COPY *.sh /var/task

FROM public.ecr.aws/lambda/provided:al2023
WORKDIR /var/task
COPY --from=build /var/task .
RUN chmod +x ./doperf.sh

RUN dnf install -y perf lttng-tools lttng-ust babeltrace procps-ng

ENTRYPOINT ./doperf.sh
