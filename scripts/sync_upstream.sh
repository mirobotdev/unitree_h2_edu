#!/usr/bin/env bash
# Pull the latest Unitree Robotics code into upstream/ and record the
# upstream commits in platform.yaml. Run from the repository root.
# Copyright 2026 MiRobot Global Pty Ltd
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
git update-index -q --refresh || true
if ! git diff-index --quiet HEAD --; then
  echo "Commit or stash local changes before syncing." >&2
  exit 1
fi

OWNER=unitreerobotics
# name:branch — copied into the repo with git subtree
SUBTREES=(unitree_sdk2:main unitree_sdk2_python:master unitree_ros2:master)
# linked as git submodules (branch is set in .gitmodules)
SUBMODULES=(unitree_rl_mjlab unitree_mujoco unitree_sim_isaaclab unitree_ros unitree_model xr_teleoperate uni_calib)

set_commit() {  # name sha -> update upstream_commit for that component in platform.yaml
  python3 - "$1" "$2" <<'PY'
import re, sys
name, sha = sys.argv[1], sys.argv[2]
text = open("platform.yaml").read()
pattern = re.compile(r"(- name: %s\n(?:    .*\n)*?    upstream_commit: )[0-9a-f]+" % re.escape(name))
text, n = pattern.subn(r"\g<1>" + sha, text)
if n != 1:
    sys.exit(f"platform.yaml: component {name} not found")
open("platform.yaml", "w").write(text)
PY
}

declare -A SHAS
for entry in "${SUBTREES[@]}"; do
  r=${entry%%:*}; branch=${entry##*:}
  url="https://github.com/$OWNER/$r"
  sha=$(git ls-remote "$url" "refs/heads/$branch" | cut -f1)
  echo "== $r @ ${sha:0:7}"
  git subtree pull --prefix="upstream/$r" "$url" "$branch" --squash \
    -m "Sync upstream/$r with $OWNER/$r@${sha:0:7}"
  SHAS["$r"]=$sha
done

# Move each submodule pin to the latest upstream commit without downloading it
# (unitree_ros alone is ~1.4 GB).
for r in "${SUBMODULES[@]}"; do
  path="upstream/$r"
  url=$(git config -f .gitmodules "submodule.$path.url")
  branch=$(git config -f .gitmodules "submodule.$path.branch" || echo main)
  sha=$(git ls-remote "$url" "refs/heads/$branch" | cut -f1)
  echo "== $r @ ${sha:0:7} (submodule)"
  git update-index --cacheinfo "160000,$sha,$path"
  SHAS["$r"]=$sha
done

# Update platform.yaml only after all subtree pulls (they need a clean tree).
for r in "${!SHAS[@]}"; do set_commit "$r" "${SHAS[$r]}"; done

git add platform.yaml upstream
if ! git diff --cached --quiet; then
  git commit -m "Update submodules and platform.yaml to latest Unitree commits"
fi
echo "Sync complete."
