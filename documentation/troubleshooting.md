[← Project overview](../README.md) · [Implementation](implementation.md) · [Security and rollback](security-considerations.md)

# Troubleshooting guide

An assigned policy alone could not explain why a user saw a blocked update interface or why two devices behaved differently. Security baselines and dedicated profiles could also configure the same setting.

| Symptom | How I would isolate it | Validation |
|---|---|---|
| Assigned ring but no recent deployment | Check device eligibility, last contact, pending restart, pause state and relevant update report. | Capture a fresh report and confirm the target build. |
| Update interface is blocked | Separate UI restriction from scan behavior and compare the setting in GPO and MDM. | Recheck the interface and actual servicing independently. |
| Identical values still show conflict | Check setting format, assignment overlap, user versus device scope and stale reports. | Leave unresolved if the evidence does not identify an owner. |
| Custom service policy reports an error | Check the provider path, data type and OS support in official documentation. | Pilot only the reviewed definition before wider use. |

## Reproduce the decision

![Annotated synthetic output](../screenshots/lab-results.png)

The scan schedules disagree, but the remote SAM values match. That match still leaves the reported conflict open until the effective policy and source are known.

[Inspect the captured rows](../examples/observed.json) · [Open the test cases](../tests/Project.Tests.ps1)

## Historical boundary

I isolated conflicting update settings on an affected endpoint and compared them with a working device. Matching SAM values did not explain the reported conflict. I retained that case as unresolved. No fleet-wide compliance improvement is claimed.
