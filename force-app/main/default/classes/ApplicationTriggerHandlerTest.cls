@isTest
private class ApplicationTriggerHandlerTest {

    @testSetup
    static void createTestData() {

        Student__c eligibleStudent = new Student__c(
            First_Name__c = 'Test',
            Last_Name__c = 'Eligible',
            Roll_Number__c = 'TEST001',
            CGPA__c = 8.50,
            Graduation_Year__c = 2027,
            Current_Backlogs__c = 0
        );
        insert eligibleStudent;

        Student__c ineligibleStudent = new Student__c(
            First_Name__c = 'Test',
            Last_Name__c = 'Ineligible',
            Roll_Number__c = 'TEST002',
            CGPA__c = 6.50,
            Graduation_Year__c = 2027,
            Current_Backlogs__c = 1
        );
        insert ineligibleStudent;

        Job_Requisition__c job = new Job_Requisition__c(
            Minimum_CGPA__c = 7.00,
            Maximum_Backlogs__c = 0
        );
        insert job;
    }

    // 1. Eligible student should be allowed to apply.
    @isTest
    static void testEligibleApplication() {

        Student__c student = [
            SELECT Id, Eligibility_Status__c
            FROM Student__c
            WHERE Roll_Number__c = 'TEST001'
            LIMIT 1
        ];

        Job_Requisition__c job = [
            SELECT Id
            FROM Job_Requisition__c
            LIMIT 1
        ];

        System.assertEquals(
            'Eligible',
            student.Eligibility_Status__c
        );

        Application__c app = new Application__c(
            Student__c = student.Id,
            Job_Requisition__c = job.Id,
            Application_Date__c = Date.today(),
            Application_Status__c = 'Submitted'
        );

        Test.startTest();
        Database.SaveResult result = Database.insert(app, false);
        Test.stopTest();

        System.assert(
            result.isSuccess(),
            'Eligible application should be accepted.'
        );
    }

    // 2. Ineligible student should be rejected.
    @isTest
    static void testIneligibleApplication() {

        Student__c student = [
            SELECT Id, Eligibility_Status__c
            FROM Student__c
            WHERE Roll_Number__c = 'TEST002'
            LIMIT 1
        ];

        Job_Requisition__c job = [
            SELECT Id
            FROM Job_Requisition__c
            LIMIT 1
        ];

        System.assertEquals(
            'Not Eligible',
            student.Eligibility_Status__c
        );

        Application__c app = new Application__c(
            Student__c = student.Id,
            Job_Requisition__c = job.Id,
            Application_Date__c = Date.today(),
            Application_Status__c = 'Submitted'
        );

        Test.startTest();
        Database.SaveResult result = Database.insert(app, false);
        Test.stopTest();

        System.assert(
            !result.isSuccess(),
            'Ineligible application should be rejected.'
        );

        System.assert(
            result.getErrors()[0].getMessage().contains(
                'not eligible'
            )
        );
    }

    // 3. Student meets general criteria but fails job-specific CGPA.
    @isTest
    static void testJobMinimumCGPAFailure() {

        Student__c student = [
            SELECT Id
            FROM Student__c
            WHERE Roll_Number__c = 'TEST001'
            LIMIT 1
        ];

        Job_Requisition__c job = [
            SELECT Id, Minimum_CGPA__c
            FROM Job_Requisition__c
            LIMIT 1
        ];

        job.Minimum_CGPA__c = 9.50;
        update job;

        Application__c app = new Application__c(
            Student__c = student.Id,
            Job_Requisition__c = job.Id,
            Application_Date__c = Date.today(),
            Application_Status__c = 'Submitted'
        );

        Test.startTest();
        Database.SaveResult result = Database.insert(app, false);
        Test.stopTest();

        System.assert(
            !result.isSuccess(),
            'Application should fail job-specific CGPA criteria.'
        );

        System.assert(
            result.getErrors()[0].getMessage().contains(
                'job requirement'
            )
        );
    }

    // 4. Verify before-update trigger execution.
    @isTest
    static void testApplicationUpdate() {

        Student__c student = [
            SELECT Id
            FROM Student__c
            WHERE Roll_Number__c = 'TEST001'
            LIMIT 1
        ];

        Job_Requisition__c job = [
            SELECT Id
            FROM Job_Requisition__c
            LIMIT 1
        ];

        Application__c app = new Application__c(
            Student__c = student.Id,
            Job_Requisition__c = job.Id,
            Application_Date__c = Date.today(),
            Application_Status__c = 'Submitted'
        );

        insert app;

        app.Application_Status__c = 'Under Review';

        Test.startTest();
        update app;
        Test.stopTest();

        Application__c updatedApp = [
            SELECT Application_Status__c
            FROM Application__c
            WHERE Id = :app.Id
        ];

        System.assertEquals(
            'Under Review',
            updatedApp.Application_Status__c
        );
    }

    // 5. Verify handler safely handles missing lookup references.
    @isTest
    static void testMissingLookupReferences() {

        Student__c student = [
            SELECT Id
            FROM Student__c
            WHERE Roll_Number__c = 'TEST001'
            LIMIT 1
        ];

        Job_Requisition__c job = [
            SELECT Id
            FROM Job_Requisition__c
            LIMIT 1
        ];

        List<Application__c> applications =
            new List<Application__c>{
                new Application__c(
                    Student__c = null,
                    Job_Requisition__c = job.Id
                ),
                new Application__c(
                    Student__c = student.Id,
                    Job_Requisition__c = null
                ),
                new Application__c(
                    Student__c = student.Id,
                    Job_Requisition__c = job.Id
                )
            };

        Test.startTest();
        ApplicationTriggerHandler.validateApplications(
            applications
        );
        Test.stopTest();

        System.assertEquals(
            3,
            applications.size(),
            'Handler should process the list without throwing an exception.'
        );
    }
}