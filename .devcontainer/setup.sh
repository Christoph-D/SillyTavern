#!/bin/bash

set -e

# Application dependencies
npm ci --ignore-scripts

# Test dependencies (Jest + Playwright)
# The Playwright version pinned in tests/package.json must stay in sync with the
# base image tag in .devcontainer/Dockerfile, which already ships the matching
# browsers under /ms-playwright - so no `playwright install` is needed here.
npm ci --ignore-scripts --prefix tests
