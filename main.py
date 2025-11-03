import ssl
import subprocess

print("OpenSSL version:", ssl.OPENSSL_VERSION)
providers = subprocess.check_output(["openssl", "list", "-providers"], text=True)
print(providers)

if "fips" in providers.lower():
    print("✅ FIPS provider active")
else:
    print("⚠️ FIPS provider not active")

import av