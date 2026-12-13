@isTest
private class RePlastixWasteTriggerTest {
    @isTest
    static void testValidWasteInsertAndUpdate() {
        Re_Plastic_Innovations_Plastic_Waste__c waste = new Re_Plastic_Innovations_Plastic_Waste__c(
            Weight__c = 250
        );
        insert waste;

        Test.startTest();
        waste.Weight__c = 300;
        update waste;
        Test.stopTest();

        Re_Plastic_Innovations_Plastic_Waste__c updated = [
            SELECT Weight__c FROM Re_Plastic_Innovations_Plastic_Waste__c WHERE Id = :waste.Id
        ];
        System.assertEquals(300, updated.Weight__c);
    }

    @isTest
    static void testInvalidZeroWeightBlocked() {
        Re_Plastic_Innovations_Plastic_Waste__c invalidWaste = new Re_Plastic_Innovations_Plastic_Waste__c(
            Weight__c = 0
        );

        Test.startTest();
        try {
            insert invalidWaste;
            System.assert(false, 'Expected validation error for zero weight.');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('greater than 0'));
        }
        Test.stopTest();
    }

    @isTest
    static void testInvalidNegativeWeightBlocked() {
        Re_Plastic_Innovations_Plastic_Waste__c negativeWaste = new Re_Plastic_Innovations_Plastic_Waste__c(
            Weight__c = -15
        );

        Test.startTest();
        try {
            insert negativeWaste;
            System.assert(false, 'Expected validation error for negative weight.');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('greater than 0'));
        }
        Test.stopTest();
    }
}
