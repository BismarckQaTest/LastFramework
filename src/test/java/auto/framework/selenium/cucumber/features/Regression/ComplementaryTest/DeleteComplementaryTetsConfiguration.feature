Feature: Delete Complementary Test Configuration
  @test @smoke
  Scenario: Cancelling delete complementary test
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open configuration option module of user
    And   I verify that the user configuration opened correctly
    Then  I try to delete the supplementary test, but I cancel deleting

  @test @smoke
  Scenario: Successful delete complementary test
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open configuration option module of user
    And   I verify that the user configuration opened correctly
    Then  I successfully removed the Supplementary Test

  @test @smoke
  Scenario: Delete complementary test that is referenced
    Given I open the Baxter website
    And   I try to login with "login_baxter" credentials
    And   I login successful
    When  I select the patient "Ape1_1838 Ape2_1838, Nom_1838 - 1838"
    And   I open configuration option module of user
    And   I verify that the user configuration opened correctly
    Then  I try to delete the referenced complementary test, but the system does not allow it.