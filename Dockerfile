# Use official Ubuntu LTS image
## example Ubuntu dockerfile with developer tools installed
## https://hub.docker.com/r/michaelirey/ubuntu-with-tools
FROM ubuntu:26.04

# Set environment variables to avoid interactive prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

# Update package list and install developer tools
RUN apt-get update && apt-get install -y \
    git \
    curl \
    vim \
    python3 \
    python3-pip \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user for security
RUN useradd -m -s /bin/bash jeis4wpi
USER jeis4wpi

# Set working directory
WORKDIR /home/jeis4wpi

# Default command
CMD ["/bin/bash"]
