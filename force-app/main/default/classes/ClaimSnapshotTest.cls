@IsTest
private class ClaimSnapshotTest {
    private static ClaimSnapshot.InputRow makeRow(Integer incomingVersion, Integer currentVersion, Boolean eventSeen) {
        ClaimSnapshot.InputRow row = new ClaimSnapshot.InputRow();
        row.incomingVersion = incomingVersion;
        row.currentVersion = currentVersion;
        row.eventSeen = eventSeen;
        return row;
    }

    @IsTest static void boundaryCases() {
        System.assertEquals('Apply snapshot', ClaimSnapshot.decide(makeRow(2, 1, false)));
        System.assertEquals('Duplicate', ClaimSnapshot.decide(makeRow(2, 2, true)));
        System.assertEquals('Stale', ClaimSnapshot.decide(makeRow(1, 2, false)));
        System.assertEquals('Stale', ClaimSnapshot.decide(makeRow(3, 3, false)));
        System.assertEquals('Invalid input', ClaimSnapshot.decide(makeRow(0, 0, false)));
        System.assertEquals('Invalid input', ClaimSnapshot.decide(null));
        System.assertEquals(0, ClaimSnapshot.evaluate(null).size());
    }

    @IsTest static void bulkOrder() {
        List<ClaimSnapshot.InputRow> batchRows = new List<ClaimSnapshot.InputRow>();
        for (Integer i = 0; i < 100; i++) {
            batchRows.add(makeRow(2, 1, false));
            batchRows.add(makeRow(2, 2, true));
        }
        Test.startTest();
        List<String> results = ClaimSnapshot.evaluate(batchRows);
        Test.stopTest();
        System.assertEquals(200, results.size());
        for (Integer i = 0; i < 200; i++) {
            String expected = Math.mod(i, 2) == 0 ? 'Apply snapshot' : 'Duplicate';
            System.assertEquals(expected, results[i]);
        }
    }
}
