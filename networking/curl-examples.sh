#!/bin/bash

# Fetch only the response headers, to see status code and server info
curl -I https://example.com

# Show the full exchange, including request headers and the TLS handshake
curl -v https://example.com

# Send a cookie with the request (placeholder, not a real session)
curl -b "session=REDACTED" https://example.com

# Show only the cookies a site sets, so I can check their flags
curl -sI https://example.com | grep -i "^set-cookie"
