#!/usr/bin/env bash
# Prerequisites: gh CLI authenticated (gh auth login), run inside your repo clone.
set -euo pipefail

# 1) Create labels
if [ -f ".github/labels.json" ]; then
  echo "Creating labels..."
  while IFS= read -r row; do
    name=$(echo "$row" | jq -r '.name')
    color=$(echo "$row" | jq -r '.color')
    desc=$(echo "$row" | jq -r '.description')
    echo "  -> $name"
    gh api \
      --method POST \
      -H "Accept: application/vnd.github+json" \
      "/repos/{owner}/{repo}/labels" \
      -f name="$name" -f color="$color" -f description="$desc" \
      >/dev/null || true
  done < <(jq -c '.[]' .github/labels.json)
fi

# 2) Milestones
echo "Creating milestones..."
gh api --method POST -H "Accept: application/vnd.github+json" "/repos/{owner}/{repo}/milestones" -f title="Sprint 1 — Foundations" -f description="Auth, NGO profiles, Issuer & Call Designer v1, Call publishing" || true
gh api --method POST -H "Accept: application/vnd.github+json" "/repos/{owner}/{repo}/milestones" -f title="Sprint 2 — Applications" -f description="Application wizard, attachments, validation engine" || true
gh api --method POST -H "Accept: application/vnd.github+json" "/repos/{owner}/{repo}/milestones" -f title="Sprint 3 — Evaluation & Decision" -f description="Eligibility, scoring UI, decision & results" || true

# 3) Project (Projects v2)
echo "Creating project (v2)..."
proj_json=$(gh project create --title "NGO Grants Platform" --format json || true)
echo "$proj_json"

# 4) Seed issues from CSV
echo "Seeding issues from issue_seeds/issues.csv (if present)..."
if [ -f "issue_seeds/issues.csv" ]; then
  tail -n +2 issue_seeds/issues.csv | while IFS=, read -r title body labels milestone; do
    echo "  -> $title"
    # shellcheck disable=SC2086
    gh issue create --title "$title" --body "$body" ${labels:+--label $labels} ${milestone:+--milestone "$milestone"} || true
  done
fi

echo "Done."
