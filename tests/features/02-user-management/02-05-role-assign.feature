@regression @any @auth
Feature: User Management - Standard User Management - Users with permission to assign roles may select which roles are available for assignment
      As a logged in site admin and a permission to Assign roles
      I will be able to assign roles to other users.
      So that only users with permission to assign roles may select which roles are available for assignment

  @check @local @development @staging @production
  Scenario: Check the Role Assign configuration
    Given I am a logged in user with the "webmaster" user
     When I go to "/admin/people/roleassign"
      And wait
     Then I should see "Role assign"

  @check @local @development @staging @production
  Scenario: Check that a Site Admin can give roles, but not Administrator
    Given I am a logged in user with the "Site admin" user
     When I go to "/admin/people/create"
      And wait
     Then the "Content editor" checkbox should be visible
      And the "Content Admin" checkbox should be visible
      And the "SEO Admin" checkbox should be visible
      And the "Site Admin" checkbox should be visible
      And the "Administrator" checkbox should not be visible
