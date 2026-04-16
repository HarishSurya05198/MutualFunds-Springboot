FROM tomcat:latest
RUN mkdir /appDocker
WORKDIR /appDocker
COPY target/mutualFunds-0.0.1-SNAPSHOT.jar /appDocker/mutualfunds-back.jar
EXPOSE 6000
# ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -jar mutualfunds.jar"]
# For Spring-Boot project, use the entrypoint below to reduce Tomcat startup time.
#ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -Djava.security.egd=file:/dev/./urandom -jar mutualfunds.jar"]
ENTRYPOINT [ "java" , "-jar" , "/appDocker/mutualfunds-back.jar" ]