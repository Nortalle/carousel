---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Publish the project site on GitHub Pages

## Context and problem statement

The maintainer decided on 2026-12-25 to publish the project on GitHub Pages ([C-08](../00-framing/README.md#constraints)): animation, 3D view and downloads ([IN-14](../00-framing/scope.md#in-scope), [K-14](../00-framing/README.md#success-criteria)).

## Decision drivers

- Static hosting, free for public repositories
- Deployed by CI from the same repository
- Maintainer's brief

## Considered options

- GitHub Pages
- Another static host (Netlify, Codeberg Pages)
- No site, files in releases only

## Decision outcome

Chosen option: "GitHub Pages", because the maintainer chose it and GitHub Actions deploys to it directly ([ADR-0007](0007-use-github-actions-for-ci.md)).

### Consequences

- Good, because no server to run
- Bad, because Pages limits a site to 1 GB, has a soft bandwidth limit of 100 GB per month and stops deployments after 10 minutes; release files that grow large go to GitHub releases instead

### Confirmation

The deployment workflow comes with the first slice that publishes the site; until then nothing is deployed.

## Pros and cons of the options

### GitHub Pages

- Good, because built in
- Bad, because tied to GitHub

### Other static host

- Good, because independent of GitHub
- Bad, because another account and deploy step

### Releases only

- Good, because simplest
- Bad, because no animation or 3D view

## More information

Every option needs a GLB conversion step for the 3D view, since OpenSCAD exports no glTF ([R-11](../00-framing/risks.md#register)). Pages availability for public repositories on GitHub Free: https://docs.github.com/en/pages/getting-started-with-github-pages/what-is-github-pages; Pages limits: https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits; actions/deploy-pages releases (v5.0.1, 2026-09-01): https://github.com/actions/deploy-pages/releases. All checked 2026-12-25.
