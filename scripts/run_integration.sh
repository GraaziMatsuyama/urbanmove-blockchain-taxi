
#!/bin/bash

set -e

# Navigate to the project root
cd "$(dirname "$0")/.."

echo "======================================"
echo " UrbanMove Blockchain Integration"
echo "======================================"

# Activate Python virtual environment
source .venv/bin/activate

# Execute blockchain integration test
python scripts/blockchain_connection.py

echo "======================================"
echo " Integration completed successfully"
echo "======================================"
