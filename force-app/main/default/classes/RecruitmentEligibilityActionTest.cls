@isTest
private class RecruitmentEligibilityActionTest {

    private static Student__c createStudent(
        String rollNumber,
        Decimal cgpa,
        Integer backlogs,
        String eligibilityStatus
    ) {
        Student__c student = new Student__c(
            First_Name__c = 'Test',
            Last_Name__c = 'Student',
            Roll_Number__c = rollNumber,
            CGPA__c = cgpa,
            Graduation_Year__c = 2027,
            Current_Backlogs__c = backlogs,
            Eligibility_Status__c = eligibilityStatus
        );

        insert student;
        return student;
    }

    @isTest
    static void testEligibleStudent() {
        Student__c student =
            createStudent('INV001', 8.50, 0, 'Eligible');

        RecruitmentEligibilityAction.Request req =
            new RecruitmentEligibilityAction.Request();
        req.studentId = student.Id;

        Test.startTest();
        List<RecruitmentEligibilityAction.Response> results =
            RecruitmentEligibilityAction.checkEligibility(
                new List<RecruitmentEligibilityAction.Request>{req}
            );
        Test.stopTest();

        System.assertEquals(1, results.size());
        System.assertEquals(true, results[0].isEligible);
        System.assertEquals('Student is eligible.', results[0].message);
    }

    @isTest
    static void testLowCGPAStudent() {
        Student__c student =
            createStudent('INV002', 6.50, 0, 'Not Eligible');

        RecruitmentEligibilityAction.Request req =
            new RecruitmentEligibilityAction.Request();
        req.studentId = student.Id;

        List<RecruitmentEligibilityAction.Response> results =
            RecruitmentEligibilityAction.checkEligibility(
                new List<RecruitmentEligibilityAction.Request>{req}
            );

        System.assertEquals(false, results[0].isEligible);
        System.assertEquals(
            'Student is not eligible according to the student eligibility status.',
            results[0].message
        );
    }

    @isTest
    static void testStudentWithBacklogs() {
        Student__c student =
            createStudent('INV003', 8.50, 2, 'Not Eligible');

        RecruitmentEligibilityAction.Request req =
            new RecruitmentEligibilityAction.Request();
        req.studentId = student.Id;

        List<RecruitmentEligibilityAction.Response> results =
            RecruitmentEligibilityAction.checkEligibility(
                new List<RecruitmentEligibilityAction.Request>{req}
            );

        System.assertEquals(false, results[0].isEligible);
    }

    @isTest
    static void testMissingStudent() {
        RecruitmentEligibilityAction.Request req =
            new RecruitmentEligibilityAction.Request();
        req.studentId = null;

        List<RecruitmentEligibilityAction.Response> results =
            RecruitmentEligibilityAction.checkEligibility(
                new List<RecruitmentEligibilityAction.Request>{req}
            );

        System.assertEquals(false, results[0].isEligible);
        System.assertEquals(
            'Student record not found.',
            results[0].message
        );
    }
}