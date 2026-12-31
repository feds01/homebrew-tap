#!/usr/bin/env bash
# Publish Formula/<name>.rb, as it is in this checkout, to main through a pull
# request: ./publish.sh <name> <version>
#
# main takes signed commits only, and only through a pull request. GitHub makes
# the commit here, and signs it. GH_TOKEN needs to write to this repository's
# contents and pull requests.
set -euo pipefail

name="$1"
version="$2"
repository="feds01/homebrew-tap"
formula="Formula/$name.rb"
branch="$name-$version"
cd "$(dirname "$0")"

# 1. Skip a formula that the tap already has, so that a release can be re-run.
if [ -z "$(git status --porcelain -- "$formula")" ]; then
    echo "The tap already has $name $version"
    exit 0
fi

# 2. Start the branch at main, again if an earlier run left it behind.
main="$(gh api "repos/$repository/git/ref/heads/main" --jq .object.sha)"
gh api "repos/$repository/git/refs" -f ref="refs/heads/$branch" -f sha="$main" --silent 2>/dev/null ||
    gh api -X PATCH "repos/$repository/git/refs/heads/$branch" -f sha="$main" -F force=true --silent

# 3. Commit the formula to it.
jq --null-input --rawfile contents "$formula" \
    --arg repository "$repository" --arg branch "$branch" --arg main "$main" \
    --arg formula "$formula" --arg headline "$name $version" '{
        query: "mutation ($input: CreateCommitOnBranchInput!) { createCommitOnBranch(input: $input) { commit { url } } }",
        variables: { input: {
            branch: { repositoryNameWithOwner: $repository, branchName: $branch },
            expectedHeadOid: $main,
            message: { headline: $headline },
            fileChanges: { additions: [{ path: $formula, contents: ($contents | @base64) }] }
        } }
    }' | gh api graphql --input - --jq .data.createCommitOnBranch.commit.url

# 4. Merge it, once GitHub has worked out that it can be.
gh pr view "$branch" --repo "$repository" --json state --jq .state 2>/dev/null | grep -qx OPEN ||
    gh pr create --repo "$repository" --base main --head "$branch" --title "$name $version" --body ""
for attempt in 1 2 3 4 5; do
    if gh pr merge "$branch" --repo "$repository" --squash --delete-branch --subject "$name $version" --body ""; then
        exit 0
    fi
    sleep $((attempt * 3))
done
echo "error: could not merge $name $version into the tap" >&2
exit 1
