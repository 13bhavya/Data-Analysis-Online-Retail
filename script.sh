#!/bin/bash

# Replace this with your GitHub username
USERNAME="13bhavya"

for repo in $(gh repo list $USERNAME --limit 35 --json name --jq '.[].name')
do
  gh repo edit "$USERNAME/$repo" --visibility private --accept-visibility-change-consequences
done