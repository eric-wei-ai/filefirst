#!/bin/bash
# filefirst setup verification script

set -e

echo "Checking filefirst services..."

# Check CalDAV/Nextcloud
if curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/status.php | grep -q "200"; then
    echo "  [OK] Nextcloud is running"
else
    echo "  [FAIL] Nextcloud not responding on :8080"
    exit 1
fi

# Check CalDAV endpoint
if curl -s -u admin:changeme http://localhost:8080/remote.php/dav/ | grep -q "multistatus"; then
    echo "  [OK] CalDAV endpoint accessible"
else
    echo "  [WARN] CalDAV endpoint not responding (check credentials)"
fi

echo ""
echo "Setup complete. Edit .env to customize credentials."
