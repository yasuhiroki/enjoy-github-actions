#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

event_list=(
  check_run
  check_suite
  create
  delete
  deployment
  deployment_status
  fork
  gollum
  issue_comment
  issues
  label
  member
  milestone
  page_build
  project
  project_card
  project_column
  public
  pull_request
  pull_request_review
  pull_request_review_comment
  push
  repository_dispatch
  status
  watch
)

for event in "${event_list[@]}"; do
  sed "s/EVENT_NAME/${event}/g" "${SCRIPT_DIR}/.github/event_base.yml" > "${SCRIPT_DIR}/.github/workflows/event_${event}.yml"
done
