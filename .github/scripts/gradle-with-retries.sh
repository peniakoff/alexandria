#!/usr/bin/env bash
set -euo pipefail

max_attempts=3
for ((attempt = 1; attempt <= max_attempts; attempt++)); do
    if ./gradlew "$@"; then
        exit 0
    else
        status=$?
    fi

    if ((attempt == max_attempts)); then
        exit "$status"
    fi

    delay=$((attempt * 10))
    echo "::warning::Gradle command failed on attempt ${attempt}/${max_attempts}; retrying in ${delay}s."
    sleep "$delay"
done
