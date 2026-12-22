FROM maven as build
WORKDIR /app
COPY . /app
RUN mvn clean package 
FROM tomcat:9
RUN rm -rf /usr/local/tomcat/webapps/*
COPY tomcat-users.xml /usr/local/tomcat/conf/tomcat-users.xml
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/myweb.war
EXPOSE 8080
CMD ["catalina.sh","run"]
