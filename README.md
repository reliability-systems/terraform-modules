# terraform-modules

Reusable, versioned, and tested Terraform modules implementing secure infrastructure defaults, standardized configurations, and cloud engineering best practices.

## Modules

| Module | Purpose |
|---|---|
| [`gcp-folder`](modules/gcp-folder) | Folder with deletion protection and per-role IAM |
| [`gcp-project`](modules/gcp-project) | Project with secure defaults, mandatory labels, APIs, optional budget |
| [`gcp-billing-budget`](modules/gcp-billing-budget) | Monthly budget with actual and forecast alerts |

## Usage

Always pin to a released tag:

```hcl
module "project" {
  source = "git::https://github.com/reliability-systems/terraform-modules.git//modules/gcp-project?ref=v0.1.0"
  # ...
}
```

## Standards every module follows

- Secure defaults: deletion protection on, no default networks, least privilege
- Input validation on every variable that has a known format
- `terraform test` with mocked providers: runs in CI with no cloud credentials
- Provider constraints as ranges (`>= 7.0, < 9.0`); consumers pin exact versions in their lock file
- No provider or backend blocks inside modules

## Versioning

One SemVer tag for the whole repo (`vMAJOR.MINOR.PATCH`), recorded in [CHANGELOG.md](CHANGELOG.md).
Breaking input or behaviour changes bump MAJOR.

```bash
git tag v0.1.0 && git push origin v0.1.0
```

## Local checks

```bash
cd modules/gcp-project
terraform init -backend=false && terraform validate && terraform test
```
