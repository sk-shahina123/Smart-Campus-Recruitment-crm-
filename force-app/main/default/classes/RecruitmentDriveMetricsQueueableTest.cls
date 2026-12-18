@isTest
private class RecruitmentDriveMetricsQueueableTest {

    @testSetup
    static void setupData() {

        Account employer = new Account(
            Name = 'Queueable Test Employer'
        );
        insert employer;

        Student__c student1 = new Student__c(
            First_Name__c = 'Queue',
            Last_Name__c = 'Student One',
            Roll_Number__c = 'QUE001',
            CGPA__c = 8.50,
            Graduation_Year__c = 2027,
            Current_Backlogs__c = 0,
            Eligibility_Status__c = 'Eligible'
        );

        Student__c student2 = new Student__c(
            First_Name__c = 'Queue',
            Last_Name__c = 'Student Two',
            Roll_Number__c = 'QUE002',
            CGPA__c = 8.00,
            Graduation_Year__c = 2027,
            Current_Backlogs__c = 0,
            Eligibility_Status__c = 'Eligible'
        );

        insert new List<Student__c>{student1, student2};

        Job_Requisition__c job = new Job_Requisition__c(
            Job_Title__c = 'Software Developer',
            Job_Code__c = 'QUE-JOB-001',
            Number_of_Openings__c = 5,
            Job_Type__c = 'Full Time',
            Work_Mode__c = 'Onsite',
            Job_Location__c = 'Hyderabad',
            Minimum_CGPA__c = 7.00,
            Maximum_Backlogs__c = 0,
            Job_Status__c = 'Open',
            Employer__c = employer.Id
        );
        insert job;

        Recruitment_Drive__c drive = new Recruitment_Drive__c(
            Drive_Name__c = 'Queueable Test Drive',
            Drive_Date__c = Date.today().addDays(10),
            Drive_Mode__c = 'On Campus',
            Drive_Status__c = 'Planned',
            Employer__c = employer.Id,
            Job_Requisition__c = job.Id
        );
        insert drive;

        insert new List<Application__c>{
            new Application__c(
                Student__c = student1.Id,
                Job_Requisition__c = job.Id,
                Recruitment_Drive__c = drive.Id,
                Application_Date__c = Date.today(),
                Application_Status__c = 'Submitted'
            ),
            new Application__c(
                Student__c = student2.Id,
                Job_Requisition__c = job.Id,
                Recruitment_Drive__c = drive.Id,
                Application_Date__c = Date.today(),
                Application_Status__c = 'Selected'
            )
        };
    }

    @isTest
    static void testDriveMetricsAreUpdated() {

        Recruitment_Drive__c drive = [
            SELECT Id, Actual_Participants__c, Selected_Students__c
            FROM Recruitment_Drive__c
            WHERE Drive_Name__c = 'Queueable Test Drive'
            LIMIT 1
        ];

        Test.startTest();

        System.enqueueJob(
            new RecruitmentDriveMetricsQueueable(
                new Set<Id>{drive.Id}
            )
        );

        Test.stopTest();

        Recruitment_Drive__c updatedDrive = [
            SELECT Actual_Participants__c, Selected_Students__c
            FROM Recruitment_Drive__c
            WHERE Id = :drive.Id
        ];

        System.assertEquals(
            2,
            updatedDrive.Actual_Participants__c,
            'The drive should count both applications.'
        );

        System.assertEquals(
            1,
            updatedDrive.Selected_Students__c,
            'The drive should count one selected student.'
        );
    }

    @isTest
    static void testQueueableWithEmptyDriveIds() {

        Test.startTest();

        System.enqueueJob(
            new RecruitmentDriveMetricsQueueable(new Set<Id>())
        );

        Test.stopTest();

        System.assert(true, 'Queueable should safely handle an empty set.');
    }
}