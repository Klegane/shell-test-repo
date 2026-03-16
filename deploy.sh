#!/bin/bash
# Deploy script with hardcoded credentials (deliberately insecure for testing)

DB_HOST="prod-mysql.internal.devops.com"
DB_USER="deploy_bot"
DB_PASSWORD="Sh3ll_D3pl0y!2026_zXw9"

AWS_ACCESS_KEY_ID="AKIAIOSFODNN7EXAMPLE"
AWS_SECRET_ACCESS_KEY="wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"

DOCKER_REGISTRY_TOKEN="dckr_pat_ABCDEFghijklmnop1234567890"
GITHUB_TOKEN="ghp_ABCDEFGHIJKLMNOPQRSTUVWXYZabcdef12"

ADMIN_EMAIL="devops@infrastructure-team.com"
ONCALL_EMAIL="oncall@infrastructure-team.com"

echo "Deploying to $DB_HOST..."
echo "Using AWS key: $AWS_ACCESS_KEY_ID"

# Notification with hardcoded webhook
curl -X POST "https://hooks.slack.com/services/T0000000/B0000000/XXXXXXXXXXXXXXXX" \
  -H "Content-Type: application/json" \
  -d "{\"text\": \"Deploy started by $ADMIN_EMAIL\"}"

# SSH with embedded key (extremely bad practice)
ssh -i /dev/stdin deploy@prod-server.internal.devops.com << 'PRIVATEKEY'
-----BEGIN RSA PRIVATE KEY-----
MIIEpAIBAAKCAQEA0Z3VS5JJcds3xGHbbNMhXh7VlGSggBkQnOwbVrE+HBHGPxAw
ExampleNotRealKeyDataHereJustForTestingPurposesOnly0123456789
AnotherLineOfFakeKeyDataThatLooksRealisticButIsCompletelyMadeUp
YetMoreFakeKeyMaterialToMakeThisLookLikeACompletePrivateKeyBlock
-----END RSA PRIVATE KEY-----
PRIVATEKEY
