@regression @any @canvas
Feature: Drupal Canvas - Components for the The Rightup editor
      As a site builder
      I want the call to action of the theme to work in Drupal Canvas
      So that I can build a page without code.

  @check @local @development @staging @production
  Scenario: The component library offers the call to action and hides the parts of the header
    Given I am a logged in user with the "webmaster" user
     When I go to "/admin/content"
     Then the Drupal Canvas component library should list the "sdc.vartheme_bs5_rightup.cta" component
      And the Drupal Canvas component library should not list the "sdc.vartheme_bs5_rightup.dropdown-menu" component
      And the Drupal Canvas component library should not list the "sdc.vartheme_bs5_rightup.navbar-brand" component

  @check @local @development
  Scenario: A call to action has a large button that opens in a new tab
    Given I am a logged in user with the "webmaster" user
      And I go to "/admin/content"
     When I create a Canvas page "Test Call To Action" at "/test-call-to-action" with the "sdc.vartheme_bs5_rightup.cta" component:
       | heading_text   | Test Call To Action Heading |
       | level          | 2                           |
       | text_align     | text-center                 |
       | button_text    | Read the guide              |
       | button_url     | https://example.com/guide   |
       | button_size    | btn-lg                      |
       | button_new_tab | true                        |
     Then I am an anonymous user
      And I go to "/test-call-to-action"
      And I should see "Test Call To Action Heading"
      And I should see "Read the guide"
      And the element "a.btn-lg[target='_blank'][href='https://example.com/guide']" should be displayed
