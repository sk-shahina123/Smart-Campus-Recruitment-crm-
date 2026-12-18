public class RecruitmentDriveMetricsQueueable
    implements Queueable {

    private Set<Id> driveIds;

    public RecruitmentDriveMetricsQueueable(Set<Id> driveIds) {
        this.driveIds = driveIds;
    }

    public void execute(QueueableContext context) {

        if (driveIds == null || driveIds.isEmpty()) {
            return;
        }

        Map<Id, Integer> applicationCounts = new Map<Id, Integer>();
        Map<Id, Integer> selectedCounts = new Map<Id, Integer>();

        for (AggregateResult result : [
            SELECT Recruitment_Drive__c driveId,
                   COUNT(Id) total
            FROM Application__c
            WHERE Recruitment_Drive__c IN :driveIds
            GROUP BY Recruitment_Drive__c
        ]) {
            applicationCounts.put(
                (Id) result.get('driveId'),
                (Integer) result.get('total')
            );
        }

        for (AggregateResult result : [
            SELECT Recruitment_Drive__c driveId,
                   COUNT(Id) total
            FROM Application__c
            WHERE Recruitment_Drive__c IN :driveIds
            AND Application_Status__c = 'Selected'
            GROUP BY Recruitment_Drive__c
        ]) {
            selectedCounts.put(
                (Id) result.get('driveId'),
                (Integer) result.get('total')
            );
        }

        List<Recruitment_Drive__c> drivesToUpdate =
            new List<Recruitment_Drive__c>();

        for (Id driveId : driveIds) {
            drivesToUpdate.add(
                new Recruitment_Drive__c(
                    Id = driveId,
                    Actual_Participants__c =
                        applicationCounts.containsKey(driveId)
                        ? applicationCounts.get(driveId) : 0,
                    Selected_Students__c =
                        selectedCounts.containsKey(driveId)
                        ? selectedCounts.get(driveId) : 0
                )
            );
        }

        if (!drivesToUpdate.isEmpty()) {
            update drivesToUpdate;
        }
    }
}