#enviroment
@Environment_Dev
#app_namme
@Versia_Renal
#version
@2024R1a
#Module
@HDAccess

Feature: Create a New Access

  @test @TestCase_3540
  Scenario: New Access
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open Accesses module
    And   I click button implantation section
    Then  I click button three points Access
    And   I click button new access
    And   I select access type "Catéter percutáneo femoral"
    When  I select location "Muñeca izquierda"
    And   I select Date of first use "10092025"
    And   I insert data into text area comments "QATestAccess"
    And   I select implantation date "10092025"
    Then  I select date of removal "11202025"
    And   I select removal center "Sistemes Renals"
    And   I click button arrow up
    And   I click button three points Access
    Then  I save the Access Data Implantation

  @test @TestCase_3542
  Scenario: Access Location
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open Accesses module
    And   I click button implantation section
    And   I check the state of access is active with colour green
    And   I click zone right location

  @test @TestCase_3543
  Scenario: Edit Access
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open Accesses module
    And   I check the state of access is active with colour green
    Then  I click button three points Access
    And   I click in edit all
    And   I insert data into text area comments "QATestAccess Modified"
    And   I click button arrow up
    And   I click button three points Access
    When  I save the Access Data Implantation
    Then  I check the Comment changed "QATestAccess Modified"



    @test @regression
    Scenario: Delete a vascular access
        Given I open the Baxter website
        And   I try to login with "login_baxter" credentials
        And   I login successful
        When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
        And   I open Accesses module
        And   I open the menu and delete access
        When  The confirmation windows open, I write password of "login_baxter" credentials and "Test"
        And   I accept delete access and accept information window
        Then  The access is deleted





