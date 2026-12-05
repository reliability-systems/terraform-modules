# gcp-folder

Creates one GCP folder with optional per-role IAM bindings. Deletion protection is on by default.

```hcl
module "nonprod" {
  source = "git::https://github.com/reliability-systems/terraform-modules.git//modules/gcp-folder?ref=v0.1.0"

  display_name = "nonprod"
  parent       = "organizations/123456789012"

  iam_bindings = {
    "roles/viewer" = ["group:platform-engineers@example.com"]
  }
}
```

| Input | Description | Default |
|---|---|---|
| `display_name` | 3-30 chars | required |
| `parent` | `organizations/<id>` or `folders/<id>` | required |
| `deletion_protection` | Block destroy | `true` |
| `iam_bindings` | `role => [members]`, authoritative per role | `{}` |

| Output | Description |
|---|---|
| `id` | `folders/<id>`, pass this to children |
| `folder_id` | Numeric ID |
| `display_name` | Display name |
