#!/bin/bash

# Exit if any command fails
set -euxo pipefail

# Log all user-data output
exec > >(tee -a /var/log/userdata-setup.log) 2>&1

echo "Starting DevOps Server Configuration"

# Update system packages
dnf update -y

# Install Java 21 first
dnf install -y java-21-amazon-corretto

# Configure Java environment
export JAVA_HOME=/usr/lib/jvm/java-21-amazon-corretto.x86_64
export PATH=$JAVA_HOME/bin:$PATH

cat > /etc/profile.d/java.sh <<'JAVAEOF'
export JAVA_HOME=/usr/lib/jvm/java-21-amazon-corretto.x86_64
export PATH=$JAVA_HOME/bin:$PATH
JAVAEOF

# Verify Java installation
java -version

# Install supporting DevOps tools
dnf install -y \
    git \
    maven \
    ansible-core \
    wget \
    curl

# Install Docker
dnf install -y docker

# Enable and start Docker
systemctl enable --now docker

# Grant Docker access to EC2 user
usermod -aG docker ec2-user

# Configure Jenkins repository
wget -O /etc/yum.repos.d/jenkins.repo \
    https://pkg.jenkins.io/rpm-stable/jenkins.repo

rpm --import https://pkg.jenkins.io/rpm-stable/jenkins.io-2026.key

# Install Jenkins after Java
dnf install -y jenkins

# Allow Jenkins to communicate with Docker
usermod -aG docker jenkins

# Enable and start Jenkins
systemctl enable jenkins
systemctl start jenkins

echo "DevOps Server Configuration Completed Successfully"
