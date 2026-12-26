#!/usr/bin/env bash
set -euo pipefail

found=$(git ls-files -- '*.p8' '*.p12' '*.mobileprovision' '*.jks' '*.keystore')

if [ -n "$found" ]; then
  echo "Signing files are tracked by Git:"
  echo "$found"
  exit 1
fi

echo "No signing files are tracked by Git."
