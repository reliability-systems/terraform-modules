# gcp-project

Creates a GCP project inside a folder with secure defaults:

- no default VPC (`auto_create_network = false`)
- `deletion_policy = PREVENT`
- mandatory labels `environment`, `owner`, `cost-center` (+ `managed-by = terraform`)
- baseline APIs plus any you add
- optional project-scoped monthly budget (uses `../gcp-billing-budget`)
- optional random suffix so globally unique IDs never collide

```hcl
module "nonprod_platform" {
  source = "git::https://github.com/reliability-systems/terraform-modules.git//modules/gcp-project?ref=v0.1.0"

  name            = "rs-nonprod-platform"
  folder_id       = "folders/123456789012"
  billing_account = "012345-6789AB-CDEF01"

  labels = {
    environment = "nonprod"
    owner       = "dinesh"
    cost-center = "platform"
  }

  activate_apis = ["compute.googleapis.com", "container.googleapis.com"]
  budget        = { amount = 75 }
}
```

To delete a project on purpose: set `deletion_policy = "DELETE"`, apply, then remove it.
