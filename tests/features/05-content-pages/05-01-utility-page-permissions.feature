@regression @acceptance @any @auth @content
Feature: Content Structure - Utility Page
      As a logged in user with a permission to manage Utility pages
      I want to be able to add a "Utility page" to the site
      So that the "Utility page" will show up in the structured menu under its parent page

  @local @development @staging @production
  Scenario: Check if an authenticated user can NOT add content
    Given I am a logged in user with the "Normal user" user
     When I go to "/node/add"
      And wait
     Then I should see "You are not authorized to access this page."

  @local @development @staging @production
  Scenario: Check if a Content editor can add content of Utility page type
    Given I am a logged in user with the "Content editor" user
     When I go to "/node/add"
      And wait
     Then I should see "Utility page"

  @local @development @staging @production
  Scenario: Check if a Content Admin can add content of Utility page type
    Given I am a logged in user with the "Content admin" user
     When I go to "/node/add"
      And wait
     Then I should see "Utility page"

  @local @development @staging @production
  Scenario: Check if a Site Admin can add content of Utility page type
    Given I am a logged in user with the "Site admin" user
     When I go to "/node/add"
      And wait
     Then I should see "Utility page"

  @local @development @staging @production
  Scenario: Check if a Super Admin can add content of Utility page type
    Given I am a logged in user with the "Super admin" user
     When I go to "/node/add"
      And wait
     Then I should see "Utility page"

  @local @development @staging @production
  Scenario: Check if the admin can add content of Utility page type
    Given I am a logged in user with the "webmaster" user
     When I go to "/node/add"
      And wait
     Then I should see "Utility page"

  @local @development @staging @production
  Scenario: Check if a user with a permission to manage Utility page content type can create Utility pages content
    Given I am a logged in user with the "Super admin" user
     When I go to "/node/add/page"
      And wait
     Then I should see "Create Utility page"
      And I should see "Title"
      And I should see "Content"
      And I should see "Search Engine Optimization (SEO) Information"
      And the option "Published" should be selected within the select element "[name='publish_state']"
      And the option "Archived / Unpublished" should be selected within the select element "[name='unpublish_state']"

  @check @local @development @staging
  Scenario: Check that visitors see the title and the text of a Utility page
    Given I am a logged in user with the "Content admin" user
     When I go to "/node/add/page"
      And I fill in "Title" with "House rules for studio visits"
      And I fill in the field "#edit-field-description-0-value" with "What to bring, and when to ring the bell."
      And I fill in the WYSIWYG field "Content" with the "<p>Ring twice and wait for the buzzer.</p>"
      And I select "Published" from "Save as"
      And I save the content
    # The message stands in the content, below the header.
     Then "main .alert-success" should have a count of 1
    Given I am an anonymous user
     When I go to the content I saved
     Then "h1" should have text "House rules for studio visits"
      And the page should have exactly one h1
      And I should see "Ring twice and wait for the buzzer."
