#!/bin/bash
: ${1:?First parameter must be PROVIDER_ID enterprise object id }
PROVIDER_ID=$1
: ${2:?Second parameter must be CONSUMER_ID }
CONSUMER_ID=$2
: ${3:?Third parameter must be APP_ROLE_ID, e.g. "v1"}
APP_ROLE_ID=$3

az rest \
  --method POST \
  --url "https://graph.microsoft.com/beta/servicePrincipals/${PROVIDER_ID}/appRoleAssignments" \
  --body "{
    \"principalId\": \"${CONSUMER_ID}\",
    \"resourceId\": \"${PROVIDER_ID}\",
    \"appRoleId\": \"${APP_ROLE_ID}\"
  }" \
    --headers 'Content-Type=application/json'
 
