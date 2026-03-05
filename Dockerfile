# Use a specific but old version to see if it flags obsolescence
FROM python:3.8-slim

# Bad Practice: Hardcoding sensitive information (Secret Leak)
ENV APP_PASSWORD="supersecretpassword123"
ENV API_KEY="AIzaSyA_Example_Key_Do_Not_Use"

USER root

# Risk: Installing development tools in a production image
RUN apt-get update && apt-get install -y \
    gcc \
    git \
    make \
    && rm -rf /var/lib/apt/lists/*

# Risk: Using ADD with a remote URL (unvalidated) 
# Scanners prefer 'curl' or 'wget' followed by checksum verification
ADD https://example.com/untrusted-binary.tar.gz /app/bin.tar.gz

WORKDIR /app

# Risk: Running as Root (Privilege Escalation)
# A good scanner should suggest creating a non-privileged user
RUN touch /app/app.log && chmod 777 /app/app.log

# Risk: Insecure use of environment variables in a shell
# Potential for shell injection if variables are misconfigured
ENTRYPOINT ["sh", "-c", "echo Starting app with key $API_KEY && python app.py"]
