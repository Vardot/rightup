@regression @any @canvas
Feature: Drupal Canvas - the shipped pages publish after an edit
      As a site builder
      I want every page The Rightup ships to publish after I change it in Drupal Canvas
      So that the Views lists on those pages never stop me publishing.

  # Canvas validates every component on a page when it is published. A Views
  # block that allows the items-per-page override, but stores no count, fails
  # that check with "Items per block must be a number" (Chaos Tools Views makes the
  # override a number field). Each scenario edits a shipped page that carries
  # such lists, publishes it through the editor and renders it for a visitor. The
  # pattern starts with a second level heading, so the headings stay in order.

  Background:
    Given I am a logged in user with the "webmaster" user

  @slow @flaky @check @local @development
  Scenario Outline: a shipped page with Views lists publishes after an edit - <title>
     When I open the "<title>" Canvas page in the editor
      And I open the "Patterns" tab in the Canvas Library
      And I insert the "Feature Highlight" pattern from the Canvas Library
      And I publish the Canvas page changes through the editor
     Then I am an anonymous user
      And I go to "<path>"
      And wait
      And I should see "Reporting Standards"
      And I should not see "The website encountered an unexpected error"

    Examples:
      | title    | path      |
      | Home     | /home     |
      | Studios  | /studios  |
      | Podcasts | /podcasts |
      | Search   | /search   |
