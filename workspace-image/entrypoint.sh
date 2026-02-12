#!/bin/bash
set -e

if [ -n "${REPO_URL:-}" ]; then
  git clone "$REPO_URL" repo
  cd repo

  if [ -n "${BRANCH_NAME:-}" ]; then
    git checkout -b "$BRANCH_NAME" || git checkout "$BRANCH_NAME"
  fi

  if [ -n "${STARTUP_CMD:-}" ]; then
    bash -lc "$STARTUP_CMD"
  fi
fi

exec sleep infinity
