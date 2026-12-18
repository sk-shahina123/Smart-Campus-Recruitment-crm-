public class StudentSharingService {

    public static void syncEligibleStudentSharing(
        List<Student__c> students
    ) {
        Set<Id> studentIds = new Set<Id>();

        for (Student__c student : students) {
            if (student.Id != null) {
                studentIds.add(student.Id);
            }
        }

        if (studentIds.isEmpty()) {
            return;
        }

        // Find the Placement Managers public group
        List<Group> managerGroups = [
            SELECT Id
            FROM Group
            WHERE DeveloperName = 'Placement_Managers'
            AND Type = 'Regular'
            LIMIT 1
        ];

        if (managerGroups.isEmpty()) {
            return;
        }

        Id managerGroupId = managerGroups[0].Id;

        // Remove only shares created by this Apex sharing feature
        List<Student__Share> oldShares = [
            SELECT Id
            FROM Student__Share
            WHERE ParentId IN :studentIds
            AND RowCause = 'Placement_Manager_Access__c'
        ];

        if (!oldShares.isEmpty()) {
            delete oldShares;
        }

        // Check the latest eligibility status
        List<Student__c> currentStudents = [
            SELECT Id, Eligibility_Status__c
            FROM Student__c
            WHERE Id IN :studentIds
        ];

        List<Student__Share> newShares =
            new List<Student__Share>();

        for (Student__c student : currentStudents) {

            if (student.Eligibility_Status__c == 'Eligible') {

                Student__Share shareRecord =
                    new Student__Share();

                shareRecord.ParentId = student.Id;
                shareRecord.UserOrGroupId = managerGroupId;
                shareRecord.AccessLevel = 'Edit';

                shareRecord.RowCause =
                    Schema.Student__Share.RowCause.Placement_Manager_Access__c;

                newShares.add(shareRecord);
            }
        }

        if (!newShares.isEmpty()) {
            insert newShares;
        }
    }
}