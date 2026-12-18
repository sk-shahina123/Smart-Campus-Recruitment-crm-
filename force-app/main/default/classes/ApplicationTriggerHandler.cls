public class ApplicationTriggerHandler {

    public static void validateApplications(
        List<Application__c> applications
    ) {

        // Read the active eligibility configuration
        Recruitment_Eligibility_Rule__mdt rule =
            Recruitment_Eligibility_Rule__mdt.getInstance(
                'Default_Eligibility_Rule'
            );

        if (rule == null || rule.Is_Active__c != true) {
            for (Application__c app : applications) {
                app.addError(
                    'Eligibility configuration is missing or inactive.'
                );
            }
            return;
        }

        Set<Id> studentIds = new Set<Id>();
        Set<Id> jobIds = new Set<Id>();

        for (Application__c app : applications) {
            if (app.Student__c != null &&
                app.Job_Requisition__c != null) {

                studentIds.add(app.Student__c);
                jobIds.add(app.Job_Requisition__c);
            }
        }

        if (studentIds.isEmpty() || jobIds.isEmpty()) {
            return;
        }

        Map<Id, Student__c> students =
            new Map<Id, Student__c>([
                SELECT Id, Eligibility_Status__c,
                       CGPA__c, Current_Backlogs__c
                FROM Student__c
                WHERE Id IN :studentIds
            ]);

        Map<Id, Job_Requisition__c> jobs =
            new Map<Id, Job_Requisition__c>([
                SELECT Id, Minimum_CGPA__c,
                       Maximum_Backlogs__c
                FROM Job_Requisition__c
                WHERE Id IN :jobIds
            ]);

        for (Application__c app : applications) {

            if (app.Student__c == null ||
                app.Job_Requisition__c == null) {
                continue;
            }

            Student__c student = students.get(app.Student__c);
            Job_Requisition__c job =
                jobs.get(app.Job_Requisition__c);

            if (student == null || job == null) {
                continue;
            }

            // General eligibility criteria from Custom Metadata
            if (student.Eligibility_Status__c != 'Eligible') {
                app.addError(
                    'This student is not eligible to apply.'
                );
                continue;
            }

            if (student.CGPA__c == null ||
                student.CGPA__c < rule.Minimum_CGPA__c) {

                app.addError(
                    'Student does not meet the minimum general CGPA requirement.'
                );
                continue;
            }

            if (student.Current_Backlogs__c == null ||
                student.Current_Backlogs__c > rule.Maximum_Backlogs__c) {

                app.addError(
                    'Student does not meet the general backlog requirement.'
                );
                continue;
            }

            // Job-specific eligibility criteria
            if (job.Minimum_CGPA__c != null &&
                student.CGPA__c < job.Minimum_CGPA__c) {

                app.addError(
                    'Student CGPA does not meet the job requirement.'
                );
                continue;
            }

            if (job.Maximum_Backlogs__c != null &&
                student.Current_Backlogs__c >
                job.Maximum_Backlogs__c) {

                app.addError(
                    'Student has more backlogs than permitted for this job.'
                );
            }
        }
    }
}