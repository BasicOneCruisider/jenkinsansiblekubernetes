# Utilise l'image Jenkins LTS comme base
FROM jenkins/jenkins:lts

# Passe en utilisateur root pour installer les outils
USER root

# Installe Git, unzip et OpenJDK 17
RUN apt-get update \
    && apt-get install -y git unzip openjdk-17-jdk

# Installe Maven
RUN curl -fsSL https://dlcdn.apache.org/maven/maven-3/3.9.11/binaries/apache-maven-3.9.11-bin.zip -o maven.zip \
    && unzip maven.zip \
    && mv apache-maven-3.9.11 /opt/maven \
    && rm maven.zip \
    && ln -s /opt/maven/bin/mvn /usr/local/bin/mvn

RUN apt-get install -y vim

# Passe en utilisateur 'jenkins'
USER jenkins