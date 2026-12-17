# GitHub Achievements: How to Earn Quickdraw, YOLO, Pull Shark and Pair Extraordinaire

GitHub achievements are badges shown on your profile for activity such as merged pull requests. This repository has one Bash script, [`earn.sh`](earn.sh), that does the activity for four of them: **Quickdraw, YOLO, Pull Shark and Pair Extraordinaire**.

All four appear on [@avviiiral’s profile](https://github.com/avviiiral?tab=achievements). _Last updated: December 2026._

## Quick start

Don’t fork: work done only in a fork may not count toward achievements.

1. [Create a new public repository](https://github.com/new) with a README.
2. Upload [`earn.sh`](earn.sh) to its `main` branch.
3. Click **Code → Codespaces → Create codespace on main**, then run:

```bash
COAUTHOR="Claude <noreply@anthropic.com>" bash earn.sh
```

The script opens and closes one issue, then creates and merges two pull requests in your repository. Leave out `COAUTHOR` to skip Pair Extraordinaire. Badges can take up to 24 hours to appear.

To run it on your own computer, install the [GitHub CLI](https://cli.github.com/) and run `gh auth login` first.

## All earnable GitHub achievements

| Achievement | How to earn it | Covered by `earn.sh` |
|---|---|---|
| Quickdraw | Close an issue or pull request within 5 minutes of opening it | Yes |
| YOLO | Merge a pull request without a code review | Yes |
| Pull Shark | Get 2 pull requests merged | Yes |
| Pair Extraordinaire | Co-author a commit in a merged pull request | Yes, with `COAUTHOR` |
| Galaxy Brain | Have 2 answers accepted in GitHub Discussions | No |
| Starstruck | Get 16 stars on a repository | No |
| Public Sponsor | Sponsor someone through GitHub Sponsors | No |

## FAQ

### Can an AI be the co-author for Pair Extraordinaire?

It worked here: the badge appeared after running the script with Claude as co-author. GitHub may change how it counts this.

### Why is my achievement not showing?

Wait 24 hours. Then check that your `git config user.email` is verified on your GitHub account, and that the pull request was merged into the default branch.

### Which achievements can no longer be earned?

Arctic Code Vault Contributor and Mars 2020 Contributor are retired.

### Is it safe to run the script many times?

Run it once. Mass-producing issues and pull requests to raise badge tiers could get your account flagged.

## Source

Criteria follow this [GitHub Community guide to achievements](https://github.com/orgs/community/discussions/176080), which is community-written, not official documentation.

## Author

[Aviral Goyal](https://github.com/avviiiral) · [Portfolio](https://aviral-goyal.netlify.app/) · [LinkedIn](https://www.linkedin.com/in/avviiiral/)
