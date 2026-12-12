
@IsTest
private class StudentRecruitDashCtrlTest {

    @IsTest
    static void testDashboardData() {

        List<Student__c> testStudents = new List<Student__c>();

        testStudents.add(new Student__c(
            First_Name__c = 'Test',
            Last_Name__c = 'Student One',
            Roll_Number__c = 'TEST001',
            Email__c = 'test1@example.com',
            CGPA__c = 8.5,
            Graduation_Year__c = 2027,
            Current_Backlogs__c = 0
        ));

        testStudents.add(new Student__c(
            First_Name__c = 'Demo',
            Last_Name__c = 'Student Two',
            Roll_Number__c = 'TEST002',
            Email__c = 'test2@example.com',
            CGPA__c = 7.5,
            Graduation_Year__c = 2027,
            Current_Backlogs__c = 0
        ));

        insert testStudents;

        Test.startTest();
        StudentRecruitmentDashboardController.DashboardData result =
            StudentRecruitmentDashboardController.getDashboardData();
        Test.stopTest();

        System.assertEquals(2, result.totalStudents);
        System.assertEquals(2, result.students.size());
      System.assertEquals(2, result.eligibleStudents);
       System.assertEquals(0, result.placedStudents);
    }
}