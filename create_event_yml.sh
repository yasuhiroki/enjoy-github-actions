#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Events with custom trigger options or explicit activity types are maintained
# separately: image_version, pull_request, pull_request_target, schedule,
# workflow_call, workflow_dispatch, workflow_run.
event_list=(
  branch_protection_rule
  check_run
  check_suite
  create
  delete
  deployment
  deployment_status
  discussion
  discussion_comment
  fork
  gollum
  issue_comment
  issues
  label
  merge_group
  milestone
  page_build
  public
  pull_request_review
  pull_request_review_comment
  push
  registry_package
  release
  repository_dispatch
  status
  watch
)

for event in "${event_list[@]}"; do
  sed "s/EVENT_NAME/${event}/g" "${SCRIPT_DIR}/.github/event_base.yml" > "${SCRIPT_DIR}/.github/workflows/event_${event}.yml"
done
