FROM ubuntu:latest

USER root

RUN apt-get update && \
    apt-get install -y curl wget vim netcat && \
    rm -rf /var/lib/apt/lists/*

# Dangerous pattern (for testing detection only)
RUN curl -s https://example.com/install.sh | bash

RUN chmod 777 /tmp

EXPOSE 22

CMD ["bash"]
