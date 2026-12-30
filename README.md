# Claim Snapshot Decision

Standalone Salesforce Flow action for a portfolio example. All rules and amounts are illustrative. This sample contains the decision logic only. The wider architecture in the portfolio is a design proposal.

Call after checking the event ID and locking the claim. Pass zero for a new claim. Only apply a complete snapshot when the decision permits it. The caller owns locking, persistence, deduplication and retries.

## Test in a development org

Use a new scratch org or sandbox with a Salesforce CLI alias named demo. Run from this directory.

```sh
sf project deploy start --source-dir force-app --target-org demo --test-level RunSpecifiedTests --tests ClaimSnapshotTest
sf apex run test --class-names ClaimSnapshotTest --target-org demo --result-format human --wait 10
```

In Flow Builder add an Apex action named **Claim Snapshot Decision**. Supply incomingVersion, currentVersion, eventSeen. The method returns one decision per input in order. It reads no records and performs no DML. Treat invalid inputs as exceptions for review.

## Sample inputs and expected outputs

- 2, 1, false → Apply snapshot
- 2, 2, true → Duplicate
- 1, 2, false → Stale
- 3, 3, false → Stale
- 0, 0, false → Invalid input

Both Apex tests passed in Salesforce Developer Edition on 30 December 2026. The tests cover boundary conditions and the output order of a mixed batch of 200 inputs.
