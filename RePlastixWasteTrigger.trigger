trigger RePlastixWasteTrigger on Re_Plastic_Innovations_Plastic_Waste__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        RePlastixWasteTriggerHandler.validateWasteRecords(Trigger.new);
    }
}
