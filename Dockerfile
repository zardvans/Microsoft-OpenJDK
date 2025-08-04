# Example using MS Build of OpenJDK image directly
FROM mcr.microsoft.com/openjdk/jdk:21-ubuntu

RUN mkdir -p /opt/app

COPY ./helloworld/target/helloworld-1.0.jar /opt/app

RUN useradd -m appuser
USER appuser

CMD ["java", "-jar", "/opt/app/helloworld-1.0.jar"]