FROM maven:3.9.9-eclipse-temurin-21
ARG TOMCAT_VERSION=9.0.115
RUN apt-get update && apt-get install -y --no-install-recommends curl postgresql-client && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL "https://archive.apache.org/dist/tomcat/tomcat-9/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}.tar.gz" -o /tmp/tomcat.tar.gz \
    && mkdir -p /opt/tomcat \
    && tar -xzf /tmp/tomcat.tar.gz --strip-components=1 -C /opt/tomcat \
    && rm /tmp/tomcat.tar.gz \
    && chmod +x /opt/tomcat/bin/*.sh
WORKDIR /workspace
