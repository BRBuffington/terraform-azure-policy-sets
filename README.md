# SS-Azure-Policy-Sets

Terraform-managed Azure Policy initiative (policy set) library. Defines a
reusable set of policy initiatives ("policy sets") and assignments scoped to
management groups via YAML configs.

## Layout

```
infra/
  main.tf                  # root: orchestrates definition + policy_set modules
  configs/
    z_tags.yaml            # common tag groups applied to all assignments
    z_backend.tfvars       # state backend (storage account / container / key)
  modules/
    definition/            # azurerm_policy_definition wrapper
    policy_set/            # azurerm_policy_set_definition + assignments
  policies/
    definitions/           # JSON policy definitions (GPN_*.json) by category
      Diagnostics/
      Monitoring/
      Security_Center/
      SQL/
      Tags/
    sets/                  # YAML policy set + assignment configs
      GPS_MG_TenantRoot.yml      # example: tenant-root MG
      GPS_MG_LandingZones.yml    # example: landing zones MG
      GPS_RG_SB_Testing.yml      # example: sandbox RG
      z_shared.yml               # variables merged into all sets
```

## Before deploying

Every scope reference in this repo uses the placeholder UUID
`00000000-0000-0000-0000-000000000000`. Replace these with your real
management group / subscription IDs before running `terraform apply`:

```
grep -r "00000000-0000-0000-0000-000000000000" infra/
```

Specifically you will need to set:

- The tenant-root management group ID in `infra/main.tf` (two locations).
- The `scope_id` on each assignment in `infra/policies/sets/*.yml`.
- Any `exclusion_ids` (subscription IDs) in the assignment blocks.

## Author convention

The `GPN_` prefix on policy definition JSON files stands for
"Generic Policy Name" — a 3-letter file-naming convention. You can rename to
match your own convention as long as you update the `json_file:` references
in the corresponding policy set YAML.

## License

MIT — see [LICENSE](LICENSE).
