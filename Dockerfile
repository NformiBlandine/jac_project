FROM jenkins/jenkins:lts-alpine-jdk21

# Skip the setup wizard
ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"

ENV CASC_JENKINS_CONFIG="/var/jenkins_home/casc.yaml"

# Copy the plugins.txt file and install plugins
COPY plugins.txt /usr/share/jenkins/ref/plugins.txt
RUN jenkins-plugin-cli --plugin-file /usr/share/jenkins/ref/plugins.txt
# Copy JCasC file into the reference directory
COPY casc.yaml /var/jenkins_home/casc.yaml

USER root

RUN apk add --no-cache maven
