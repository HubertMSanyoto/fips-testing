# FIPS Compliance Testing Script

A simple Python script to test if your environment complies with FIPS (Federal Information Processing Standards) cryptographic requirements.

## What This Script Does

The `main.py` script checks whether FIPS mode is active in your OpenSSL installation by:

1. **Checking OpenSSL Version**: Displays the current OpenSSL version being used
2. **Listing Providers**: Shows all available OpenSSL providers (including FIPS provider)
3. **FIPS Status Check**: Verifies if the FIPS provider is active and reports the status

## Docker Testing Environment

For comprehensive FIPS testing, especially on systems where FIPS isn't natively enabled, use the provided Docker setup with RHEL (Red Hat Enterprise Linux).

### Quick Start with Docker

```bash
# Build and run the FIPS test
docker compose up --build

# Clean up when done
docker compose down
```