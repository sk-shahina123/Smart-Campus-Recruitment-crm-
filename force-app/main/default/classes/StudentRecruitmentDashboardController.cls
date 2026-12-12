
public with sharing class StudentRecruitmentDashboardController {

    public class DashboardData {
        @AuraEnabled public Integer totalStudents { get; set; }
        @AuraEnabled public Integer eligibleStudents { get; set; }
        @AuraEnabled public Integer placedStudents { get; set; }
        @AuraEnabled public List<Student__c> students { get; set; }
    }

    @AuraEnabled(cacheable=true)
    public static DashboardData getDashboardData() {

        DashboardData result = new DashboardData();

        result.totalStudents = [
            SELECT COUNT()
            FROM Student__c
        ];

        result.students = [
            SELECT Id,
                   First_Name__c,
                   Last_Name__c,
                   Email__c,
                   Phone__c,
                   Roll_Number__c,
                   CGPA__c,
                   Graduation_Year__c,
                   Current_Backlogs__c,
                   Placement_Status__c,
                   Eligibility_Status__c,
                   CGPA_Category__c,
                   Total_Skills__c
            FROM Student__c
            ORDER BY CreatedDate DESC
            LIMIT 500
        ];

        result.eligibleStudents = 0;
        result.placedStudents = 0;

        for (Student__c student : result.students) {

            if (student.Eligibility_Status__c == 'Eligible') {
                result.eligibleStudents++;
            }

            if (student.Placement_Status__c == 'Placed') {
                result.placedStudents++;
            }
        }

        return result;
    }
}