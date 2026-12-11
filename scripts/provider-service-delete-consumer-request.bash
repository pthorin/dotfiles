#!/bin/bash
: ${1:?First parameter must be PROVIDER_ID enterprise object id }
PROVIDER_ID=$1
: ${2:?Second parameter must be CONSUMER_ID }
CONSUMER_ID=$2
: ${3:?Third parameter must be APP_ROLE_ID, e.g. "v1"}
APP_ROLE_ID=$3

# Find the appRoleAssignment ID
APP_ROLE_ASSIGNMENT_ID=$(az rest \
 --method GET \
 --url "https://graph.microsoft.com/beta/servicePrincipals/${CONSUMER_ID}/appRoleAssignments" \
 --query "value[?resourceId=='${PROVIDER_ID}' && appRoleId=='${APP_ROLE_ID}'].id | [0]" -o tsv)

if [ -z "$APP_ROLE_ASSIGNMENT_ID" ]; then
 echo "App role assignment not found."
 exit 1
fi


# Delete the app role assignment
az rest \
 --method DELETE \
 --url "https://graph.microsoft.com/beta/servicePrincipals/${CONSUMER_ID}/appRoleAssignments/${APP_ROLE_ASSIGNMENT_ID}"

echo "App role assignment deleted."
