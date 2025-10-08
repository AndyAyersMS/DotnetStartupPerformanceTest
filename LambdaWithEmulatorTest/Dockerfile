ARG TARGET_FRAMEWORK


FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG TARGET_FRAMEWORK
WORKDIR /src

RUN apt-get update && apt-get install -y unzip

COPY *.csproj .
COPY ["packs/*.nupkg", "/var/packs/"]
RUN cd /var/packs && \
    for nupkg in *.nupkg; do \
        if [ -f "$nupkg" ]; then \
            echo "Extracting $nupkg" && \
            unzip "$nupkg" && \
            rm "$nupkg"; \
        fi; \
    done

RUN ls -l /var/packs

RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -f ${TARGET_FRAMEWORK} --self-contained true -r linux-x64 -o /var/task

# RUN dotnet symbol --symbols /var/task/*.so -o /var/task
# RUN dotnet symbol --symbols /var/task/*.dll -o /var/task



# RUN  ls -l /var/task/libcoreclr.so

FROM public.ecr.aws/lambda/provided:al2023
ARG PATCH_VERSION

WORKDIR /var/task
COPY --from=build /var/task .

# COPY ${PATCH_VERSION}  .

RUN ls -l /var/task/libcoreclr.so
# RUN ls -l /var/task/*.dll

# RUN dnf install -y perf

ENTRYPOINT ["/usr/local/bin/aws-lambda-rie", "./bootstrap"]
