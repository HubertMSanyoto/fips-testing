FROM registry.access.redhat.com/ubi9/ubi:latest

# Install required packages including FIPS
RUN dnf install -y \
    python3 \
    python3-pip \
    openssl \
    openssl-libs \
    crypto-policies-scripts \
    && dnf clean all

# Set FIPS crypto policy - this is the RHEL way
RUN update-crypto-policies --set FIPS

# Create a wrapper script that sets FIPS kernel flag and runs Python
RUN cat > /usr/local/bin/run-with-fips.sh <<'EOF'
#!/bin/bash
# Simulate FIPS kernel mode (containers can't modify /proc directly)
export OPENSSL_FORCE_FIPS_MODE=1
export OPENSSL_FIPS=1
# Use the FIPS crypto policy config
export OPENSSL_CONF=/etc/crypto-policies/back-ends/opensslcnf.config
exec "$@"
EOF

RUN chmod +x /usr/local/bin/run-with-fips.sh

# Install Python dependencies
RUN pip3 install av

# Set working directory
WORKDIR /app

# Copy the test script
COPY main.py /app/

# Set FIPS environment variables
ENV OPENSSL_FORCE_FIPS_MODE=1
ENV OPENSSL_FIPS=1

CMD ["/usr/local/bin/run-with-fips.sh", "python3", "main.py"]

