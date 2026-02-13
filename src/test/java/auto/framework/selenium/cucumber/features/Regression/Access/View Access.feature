#enviroment
@Environment_Dev
#app_namme
@Versia_Renal
#version
@2024R1a
#Module
@HDAccess

Feature: View Access

    @test @regression
    Scenario: New Access
        Given I open the Baxter website
        And   I try to login with "login_baxter" credentials
        And   I login successful
        When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
        And   I open Accesses module
        And   I click location accesses
        When  I add all data correctly for add the Access: Access type "Catéter percutáneo femoral", Location "Muñeca izquierda", Date of first use "06102024", comment "QATestAccess", implantation date "06102024", date of removal "06212024" and removal center "Sistemes Renals"
        Then  I save the Access Data Implantation


  @test @TestCase_3553
  Scenario: Implantation for HD Access
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open Accesses module
    And   I check that the main manu showed with Implantation, Evaluation and Complications
    Then  I check that the sections Location, Access Data and Swab Showed

  @test @TestCase_3554
    Scenario: Evaluation for HD Access
        Given I open the Baxter website
        And   I try to login with "login_baxter" credentials
        And   I login successful
        When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
        And   I open Accesses module
        And   I check that the main manu showed with Implantation, Evaluation and Complications
        When  I select the Evaluation in main menu
        Then  I check that the sections Location, Follow-Up, Evaluation and Historic Photographs of Accesses


  @test @TestCase_3555
    Scenario: Complications
        Given I open the Baxter website
        And   I try to login with "login_baxter" credentials
        And   I login successful
        When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
        And   I open Accesses module
        And   I check that the main manu showed with Implantation, Evaluation and Complications
        When  I select the Complications in main menu
        Then  I check that the sections Location, Complications, Interventions, Observations, Medications and Hospitalisations

  @test @TestCase_3895
  Scenario: Implantation for PD Access
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    And   I Select the Group of patients "Paciente DP"
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open Accesses module
    And   I check that the main manu showed with Implantation, Evaluation and Complications
    Then  I check that the sections Location, Access Data and Swab Showed
    And   I verify section change of extension is displayed

  @test @TestCase_3896
  Scenario: Zoom the Vascular  Access Location
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    And   I Select the Group of patients "Paciente DP"
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open Accesses module
    And   I click button implantation section
    Then   I check the state of access is active with colour green

  @test @TestCase_4458
  Scenario: Evaluation for PD Access
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    And   I Select the Group of patients "Paciente DP"
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open Accesses module
    And   I click button implantation section
    And   I verify section change of extension is displayed
    Then  I click button arrow up
    When  I select the Evaluation in main menu
    And   I verify Historic Photographs of Accesses
















