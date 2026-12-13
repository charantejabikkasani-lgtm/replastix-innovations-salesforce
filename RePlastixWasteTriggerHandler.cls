public with sharing class RePlastixWasteTriggerHandler {
    public static void validateWasteRecords(List<Re_Plastic_Innovations_Plastic_Waste__c> wasteList) {
        for (Re_Plastic_Innovations_Plastic_Waste__c waste : wasteList) {
            if (waste.Weight__c != null && waste.Weight__c <= 0) {
                waste.Weight__c.addError('Plastic waste weight must be greater than 0.');
            }
        }
    }
}
