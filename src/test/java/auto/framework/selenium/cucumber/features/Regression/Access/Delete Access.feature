#enviroment
@Environment_Dev
#app_namme
@Versia_Renal
#version
@2024R1a
#Module
@HDAccess

Feature: Delete Access

  @test @TestCase_3928
  Scenario: Cancel a vascular access deletion
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open Accesses module
    And   I click button implantation section
    Then  I click button three points Access
    And   I click button delete
    When  The confirmation windows open, I write password of "login_baxter" credentials and "Test"
    And   I Cancel delete access and accept information window


  @test @TestCase_3549
  Scenario: Delete a vascular access
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open Accesses module
    And   I click button implantation section
    And   I check the state of access is active with colour green
    Then  I click button three points Access
    And   I click button delete
    When  The confirmation windows open, I write password of "login_baxter" credentials and "Test"
    And   I accept delete access and accept information window






