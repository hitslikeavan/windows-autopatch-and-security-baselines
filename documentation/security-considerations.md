[← Project overview](../README.md) · [Implementation](implementation.md) · [Troubleshooting](troubleshooting.md)

# Security and rollback

**Access.** The collector reads an allow-list of local settings and service states. Computer-scope Group Policy reporting can require elevation. Keep exported policies, security descriptors and tenant information private.

**Safety.** The examples never delete policy keys, disable security controls, force a restart or change update deadlines. Correct configuration through its approved management source. Use a small pilot and preserve independent security monitoring.

**Rollback.** Restore the prior assignment, exclusion or setting version through the controlling platform. Confirm effective settings after sync. Removing an assignment may leave a value in place. Compare against the original snapshot and confirm protection health before closing.

## Scope of verification

The bundled test suite uses synthetic inputs and temporary local files. It does not check a live tenant, deploy software or change enterprise settings. The decision table and screenshot were produced for this portfolio. No production export is included.
