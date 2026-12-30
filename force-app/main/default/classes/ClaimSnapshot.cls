public with sharing class ClaimSnapshot {
    public class InputRow {
        @InvocableVariable(required=true) public Integer incomingVersion;
        @InvocableVariable(required=true) public Integer currentVersion;
        @InvocableVariable(required=true) public Boolean eventSeen;
    }

    @InvocableMethod(label='Claim Snapshot Decision')
    public static List<String> evaluate(List<InputRow> rows) {
        List<String> decisions = new List<String>();
        if (rows == null) return decisions;
        for (InputRow row : rows) {
            decisions.add(decide(row));
        }
        return decisions;
    }

    public static String decide(InputRow r) {
        if (r == null) return 'Invalid input';
        if (r.incomingVersion == null || r.incomingVersion < 1 ||
            r.currentVersion == null || r.currentVersion < 0 || r.eventSeen == null)
            return 'Invalid input';
        if (r.eventSeen) return 'Duplicate';
        if (r.incomingVersion <= r.currentVersion) return 'Stale';
        return 'Apply snapshot';
    }
}
