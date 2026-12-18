trigger StudentSharingTrigger on Student__c (after insert,after update) {
    StudentSharingService.syncEligibleStudentSharing(
        Trigger.new
    );
    

}