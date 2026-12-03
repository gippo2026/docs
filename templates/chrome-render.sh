#!/usr/bin/env bash
# Wrapper for Hallmark's render tier: adds the flags this container requires.
exec @CHROME@ --no-sandbox --disable-dev-shm-usage "$@"
