@isTest
private class StudentSharingServiceTest {

    @isTest
    static void testEligibleStudentSharing() {

        // Find or create the Placement Managers public group
        List<Group> managerGroups = [
            SELECT Id
            FROM Group
            WHERE DeveloperName = 'Placement_Managers'
            AND Type = 'Regular'
            LIMIT 1
        ];

        Group managerGroup;

        if (managerGroups.isEmpty()) {
            managerGroup = new Group(
                Name = 'Placement Managers',
                DeveloperName = 'Placement_Managers',
                Type = 'Regular'
            );
            insert managerGroup;
        } else {
            managerGroup = managerGroups[0];
        }

        Student__c student;

        // Create an eligible student
        System.runAs(new User(
            Id = UserInfo.getUserId()
        )) {
            student = new Student__c(
                First_Name__c = 'Test',
                Last_Name__c = 'Eligible',
                Roll_Number__c = 'TESTSHARE001',
                CGPA__c = 8.50,
                Graduation_Year__c = 2027,
                Current_Backlogs__c = 0,
                Eligibility_Status__c = 'Eligible'
            );

            insert student;
        }

        // Verify the Apex-managed sharing record
        List<Student__Share> shares = [
            SELECT Id, ParentId, UserOrGroupId,
                   AccessLevel, RowCause
            FROM Student__Share
            WHERE ParentId = :student.Id
            AND RowCause = 'Placement_Manager_Access__c'
        ];

        System.assertEquals(
            1,
            shares.size(),
            'An eligible student should be shared with Placement Managers.'
        );

        System.assertEquals(
            managerGroup.Id,
            shares[0].UserOrGroupId,
            'The record should be shared with the Placement Managers group.'
        );

        System.assertEquals(
            'Edit',
            shares[0].AccessLevel,
            'Placement Managers should have Edit access.'
        );

        System.assertEquals(
            'Placement_Manager_Access__c',
            String.valueOf(shares[0].RowCause),
            'The custom Apex Sharing Reason should be used.'
        );
    }
}