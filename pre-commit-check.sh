#!/bin/bash

echo " scanning commits to prevent sensitive data expose"

if git diff --cached | grep -i "secret"; then 
    echo " sensitvie data detected, commit will be blocked."
    exit 1
fi

echo " No sensitive data detected, commit check passed."
exit 0