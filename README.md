# Tracing conflicting Windows update policies

![Windows Autopatch · Intune · Group Policy · PowerShell](diagrams/technologies.svg)

**Policy investigation** · Windows management · [Implementation](documentation/implementation.md) · [Troubleshooting](documentation/troubleshooting.md) · [Security](documentation/security-considerations.md)

## Project overview

I compared Windows Update behavior across endpoints managed through Intune and Windows Autopatch. One device carried legacy settings that disagreed with its cloud policies. Another appeared current without those values.

### Business problem

An assigned policy alone could not explain why a user saw a blocked update interface or why two devices behaved differently. Security baselines and dedicated profiles could also configure the same setting.

### What I did

I inspected OS builds, service states, local policy values and cloud management evidence. I investigated overlapping antivirus schedules, signature intervals, remote SAM settings and a custom service configuration.

## Results and business impact

I isolated conflicting update settings on an affected endpoint and compared them with a working device. Matching SAM values did not explain the reported conflict. I retained that case as unresolved. No fleet-wide compliance improvement is claimed.

> **Evidence note** — The demonstration uses synthetic inputs. Its results are separate from my historical observations above.

## Architecture and workflow

```mermaid
flowchart TD
  A["Legacy Group Policy"] --> C["Effective device settings"]
  B["Intune profiles and baselines"] --> C
  C --> D["Compare with a working device"]
  D --> E{"Different values?"}
  E -->|Yes| F["Trace assignment and policy owner"]
  E -->|No| G["Check applicability and reporting"]
  F --> H["Pilot a single approved change"]
  H --> I["Verify update history and controls"]
```

The comparison identifies differences without choosing a winning policy.

## Implementation

Record device state and assignment context. Translate policies into comparable values before investigating differences.

[Read the step-by-step guide](documentation/implementation.md) · [Workflow SVG](diagrams/workflow.svg) · [Decision diagram](diagrams/decision.svg)

### Run the demonstration

From the repository root, use Windows PowerShell 5.1 or PowerShell 7 on Windows. This command reads local examples and requires no tenant credentials.

```powershell
./scripts/Get-PolicyFindings.ps1 | Format-Table -AutoSize
```

![Synthetic PowerShell results for Windows management](screenshots/lab-results.png)

**How to read the result.** The scan schedules disagree, but the remote SAM values match. That match still leaves the reported conflict open until the effective policy and source are known.

[Captured JSON](examples/observed.json) · [Standalone HTML report](examples/report.html) · [Test cases](tests/Project.Tests.ps1)

## Scripts and source code

| File | Purpose |
|---|---|
| [Get-PolicyFindings.ps1](scripts/Get-PolicyFindings.ps1) | Compares normalized values and distinguishes differences from missing information. |
| [Get-UpdateSnapshot.ps1](scripts/Get-UpdateSnapshot.ps1) | Reads selected update settings, Windows build and service state on one authorized x64 endpoint. |
| [policies.csv](examples/policies.csv) | Paired fictional GPO, MDM and baseline observations for the comparison exercise. |

<details>
<summary>Verify the example and inspect the workflow</summary>

Run `./tests/Verify.ps1` from the project root with Pester installed. It parses the PowerShell files, compares the demonstration with the captured output and runs the [project tests](tests/Project.Tests.ps1). The [Windows workflow](.github/workflows/checks.yml) supports manual runs and relevant pull requests. It checks both PowerShell hosts and runs PSScriptAnalyzer when available.

Treat any optional connected step in the implementation guide as a separate lab exercise.

</details>

## Challenges and troubleshooting

**Assigned ring but no recent deployment.** Check device eligibility, last contact, pending restart, pause state and relevant update report. Capture a fresh report and confirm the target build.

[Review the other failure cases and validation steps](documentation/troubleshooting.md)

## Security considerations

**Access.** The collector reads an allow-list of local settings and service states. Computer-scope Group Policy reporting can require elevation. Keep exported policies, security descriptors and tenant information private.

[Deployment boundaries and rollback](documentation/security-considerations.md)

## What I learned

Comparing two machines helped me separate a transient service state from configuration that persists. I now start by asking which policy is responsible for the setting.

### Skills demonstrated

Windows servicing, MDM and GPO analysis, security baseline comparisons, incident isolation and change planning.

### Future improvements

I would collect device policy snapshots before and after sync, associate each setting with one owner and compare update history across a controlled pilot ring.

---

[Change log](CHANGELOG.md) · [Portfolio](https://github.com/hitslikeavan/hitslikeavan)
