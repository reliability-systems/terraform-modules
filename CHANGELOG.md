# Changelog

All notable changes follow [Semantic Versioning](https://semver.org/). One version covers the whole repo.

## v0.1.1

- `gcp-billing-budget`: only send `all_updates_rule` when it is non-default. Fixes a perpetual diff on every plan (the Budget API omits a default-only block on read).

## v0.1.0

- `gcp-folder`: folder with deletion protection and per-role IAM bindings
- `gcp-project`: project in a folder, no default VPC, mandatory labels, API enablement, optional budget
- `gcp-billing-budget`: account- or project-scoped monthly budget with actual and forecast alerts
