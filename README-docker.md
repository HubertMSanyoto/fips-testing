# Running FIPS Test on RHEL with Docker

This directory contains Docker setup to test your Python script on RHEL with FIPS enabled.

## Prerequisites

- Docker installed on your system
- Internet connection (to pull RHEL UBI image)

## Files

- `Dockerfile` - RHEL 9 based image with FIPS enabled
- `docker-compose.yml` - Docker Compose configuration
- `main.py` - Your test script

## Quick Start

### Option 1: Using Docker Compose (Recommended)

```bash
# Build and run
docker-compose up --build

# Clean up
docker-compose down
```

### Option 2: Using Docker directly

```bash
# Build the image
docker build -t rhel-fips-test .

# Run the container
docker run --rm rhel-fips-test

# Or run interactively to debug
docker run --rm -it rhel-fips-test /bin/bash
```

## What the Setup Does

1. **Base Image**: Uses Red Hat Universal Base Image (UBI) 9
2. **FIPS Setup**: 
   - Installs `fips-mode-setup` and `crypto-policies`
   - Enables FIPS mode
   - Sets crypto policy to FIPS
3. **Dependencies**: Installs Python 3, OpenSSL, and the `av` library
4. **Runs**: Executes your `main.py` script to verify FIPS is working

## Expected Output

If FIPS is properly enabled, you should see:

```
OpenSSL version: OpenSSL 3.x.x (with FIPS)
...
✅ FIPS provider active
```

## Troubleshooting

### FIPS not enabled in container

FIPS mode in containers can be tricky. Try:

```bash
# Run with privileged mode (not recommended for production)
docker run --privileged --rm rhel-fips-test

# Or check FIPS status manually
docker run --rm -it rhel-fips-test /bin/bash
fips-mode-setup --check
cat /proc/sys/crypto/fips_enabled
```

### PyAV import fails

If `import av` fails, you may need additional system libraries:

```bash
docker run --rm -it rhel-fips-test /bin/bash
dnf install -y ffmpeg-free-devel
pip3 install av --no-binary av
```

## Alternative: Using Podman (Red Hat's Docker alternative)

```bash
# Podman is recommended for RHEL/Fedora systems
podman build -t rhel-fips-test .
podman run --rm rhel-fips-test
```

## Notes

- The UBI images are freely available but for production use, you may need RHEL subscriptions
- FIPS mode in containers may behave differently than on bare metal RHEL
- Some cryptographic operations may be slower in FIPS mode

