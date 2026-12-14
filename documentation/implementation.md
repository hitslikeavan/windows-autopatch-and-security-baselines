[← Project overview](../README.md) · [Troubleshooting](troubleshooting.md) · [Security and rollback](security-considerations.md)

# Tracing conflicting Windows update policies

**Implementation guide** · Policy investigation

I inspected OS builds, service states, local policy values and cloud management evidence. I investigated overlapping antivirus schedules, signature intervals, remote SAM settings and a custom service configuration.

![Legacy settings · Intune profile · Values differ? · Inspect effective state · Check assignments](../diagrams/decision.svg)

**On this page**  
Build the comparison · What prompted the investigation · Validate a proposed correction · Technical references

## Build the comparison

1. Select a device showing the issue and a comparable healthy device. Record OS edition, build, update ring, management check-in and the specific quality update under review. Separate a policy assignment problem from a download or install failure.
2. On each authorized endpoint, use a native 64-bit Windows PowerShell session to collect a narrow snapshot. Keep Group Policy reports in a restricted local directory.

```powershell
./scripts/Get-UpdateSnapshot.ps1 | Format-List
gpresult /scope computer /r
Get-Service -Name wuauserv,BITS | Select-Object Name,Status,StartType
```

3. Inspect the Intune per-setting report and the applied Group Policy source. The local PolicyManager view is useful evidence but cannot on its own determine the winning configuration or all assignments. Group Policy results also omit cloud-only settings.
4. Translate raw values to comparable meanings before populating the [example CSV](../examples/policies.csv). Different providers can use different scales. Document edition applicability and device versus user targeting.

## What prompted the investigation

| Observed item | Why I investigated |
|---|---|
| Legacy `NoAutoUpdate` set to 1 | A previous policy could interfere with the intended automatic update configuration |
| Opposed `SetDisableUXWUAccess` values | UI access and background servicing require separate checks |
| Stopped update and transfer services | A snapshot is insufficient to infer a broken startup configuration |
| Matching remote SAM descriptors | I still needed assignment source, scope, last sync and applicability |

The script compares normalized strings. It does not simulate CSP precedence or parse security descriptors. In the fixture, two sources agree on two settings. That is a reason to check the underlying report before making an edit.

## Validate a proposed correction

Identify the owner for one setting. Capture the existing assignments and exclusions. Change one approved policy in a pilot group, allow check-in, refresh Group Policy when appropriate and collect the same data again. Verify the intended update through Windows update history and the expected build. Confirm that security controls remain effective. Keep deadlines and restart behavior visible to the pilot owner.

## Technical references

[Windows Autopatch](https://learn.microsoft.com/en-us/windows/deployment/windows-autopatch/) · [Update policy CSP](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-update) · [Group Policy results](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/gpresult)
