#!/usr/bin/env bash

set -euo pipefail

# NEW NOTE
curl -u admin:admin123 -X POST -H "Content-Type: application/json" \
-d '{"content":"Hello World"}' http://localhost:8080/notes

# CHECK RESULT
curl -u admin:admin123 http://localhost:8080/notes
