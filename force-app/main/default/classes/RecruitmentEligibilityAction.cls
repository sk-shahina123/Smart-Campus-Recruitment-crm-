public class RecruitmentEligibilityAction {

    public class Request {
        @InvocableVariable(required=true)
        public Id studentId;
    }

    public class Response {
        @InvocableVariable
        public Boolean isEligible;

        @InvocableVariable
        public String message;
    }

    @InvocableMethod(label='Check Student Recruitment Eligibility')
    public static List<Response> checkEligibility(List<Request> requests) {

        List<Response> results = new List<Response>();
        Set<Id> studentIds = new Set<Id>();

        Recruitment_Eligibility_Rule__mdt rule =
            Recruitment_Eligibility_Rule__mdt.getInstance(
                'Default_Eligibility_Rule'
            );

        for (Request req : requests) {
            if (req.studentId != null) {
                studentIds.add(req.studentId);
            }
        }

        Map<Id, Student__c> students = new Map<Id, Student__c>();

        if (!studentIds.isEmpty()) {
            students = new Map<Id, Student__c>([
                SELECT Id, CGPA__c, Current_Backlogs__c,
                       Eligibility_Status__c
                FROM Student__c
                WHERE Id IN :studentIds
            ]);
        }

        for (Request req : requests) {
            Response res = new Response();
            Student__c student = students.get(req.studentId);

            if (rule == null || rule.Is_Active__c != true) {
                res.isEligible = false;
                res.message = 'Eligibility rule is missing or inactive.';

            } else if (student == null) {
                res.isEligible = false;
                res.message = 'Student record not found.';

            } else if (student.Eligibility_Status__c != 'Eligible') {
                res.isEligible = false;
                res.message = 'Student is not eligible according to the student eligibility status.';

            } else if (student.CGPA__c == null ||
                       student.CGPA__c < rule.Minimum_CGPA__c) {
                res.isEligible = false;
                res.message = 'Student does not meet the minimum CGPA requirement.';

            } else if (student.Current_Backlogs__c == null ||
                       student.Current_Backlogs__c > rule.Maximum_Backlogs__c) {
                res.isEligible = false;
                res.message = 'Student does not meet the backlog requirement.';

            } else {
                res.isEligible = true;
                res.message = 'Student is eligible.';
            }

            results.add(res);
        }

        return results;
    }
}