# RePlastix Innovations: Transforming Plastic Waste into Sustainable Solutions

A Salesforce Platform solution designed to manage plastic waste collection, recycling operations, sustainable product inventory, customer orders, and automated restock workflows.

## Data Model (Custom Objects)
* **Re Plastic Innovations Recycling Center** (`Re_Plastic_Innovations_Recycling_Center__c`) — Tracks recycling facilities, capacity, and regional assignments.
* **Re Plastic Innovations Plastic Waste** (`Re_Plastic_Innovations_Plastic_Waste__c`) — Tracks collected plastic waste batches (`Weight__c`, `Type__c`, `Status__c`, `Collection_Date__c`, `Location__c`, and `Recycling_Center__c`).
* **Re Plastic Innovations Recycled Product** (`Re_Plastic_Innovations_Recycled_Product__c`) — Catalog of sustainable products produced from recycled materials.
* **Re Plastic Innovations Order** (`Re_Plastic_Innovations_Order__c`) — Customer orders for recycled products.
* **Re Plastic Innovations Restock Request** (`Re_Plastic_Innovations_Restock_Request__c`) — Tracks inventory restock requests when stock runs low.

## Security & Access Control
* **Organization-Wide Defaults (OWD):** Configured private/controlled access across custom objects to enforce least-privilege visibility.
* **Roles & Profiles:** Configured custom role hierarchy (including **Operations Manager** and **Field & Procurement Specialist**) and custom profile permissions (`RePlastix Field Collector Profile`).
* **Sharing Rules:** Configured record sharing rules to grant appropriate cross-team visibility while restricting unauthorized edits.

## Declarative Automation (Record-Triggered Flow)
* **Flow Name:** `RePlastix Waste Recycled Automation`
* **Trigger:** Fires when a `Re_Plastic_Innovations_Plastic_Waste__c` record is updated to `Status__c = 'Recycled'`.
* **Action:** Automatically creates a high-priority follow-up **Task** (`Subject`: `Verify Recycled Output & Restock Request`, `Status`: `Not Started`, `Priority`: `High`, `ActivityDate`: Today, assigned to the record owner).

## Programmatic Validation (Apex Trigger & Handler)
* **`RePlastixWasteTrigger.trigger`** (`before insert`, `before update`) delegates validation to **`RePlastixWasteTriggerHandler.cls`**.
* Enforces data integrity by blocking any plastic waste record with `Weight__c <= 0` (`Plastic waste weight must be greater than 0.`).
* Covered by **`RePlastixWasteTriggerTest.cls`** testing valid inserts/updates as well as zero and negative weight rejections.
