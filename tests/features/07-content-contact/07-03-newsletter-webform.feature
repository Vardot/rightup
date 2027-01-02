@regression @any @content
Feature: Frontend Webform - Newsletter Subscribe
      As a marketer
      I want the Newsletter Subscribe form on the Home and Contact Us pages
      So that visitors can subscribe and we can see their emails in the back-end.

  # The Home Canvas page ships the Newsletter Subscribe webform in its subscribe
  # block, so there is nothing to add here.
  @check @local @development @staging @production
  Scenario: The homepage carries the Newsletter form
    Given I am an anonymous user
     When I go to the homepage
      And wait
     Then I should see "Subscribe"
      And I should see a "Email" element

  @check @local @development
  Scenario: Add the Newsletter form to the Contact Us page
    Given I am a logged in user with the "webmaster" user
      And I add the "Newsletter Subscribe (newsletter_subscribe)" webform to the bottom of the "Contact Us" Canvas page and publish it
     When I am an anonymous user
      And I go to "/contact-us"
      And wait
     Then I should see "Subscribe"
      And I should see a "Email" element

  @check @local @development
  Scenario: A subscription from the homepage is recorded in the back-end
    Given I am an anonymous user
     When I go to the homepage
      And wait
      And I fill in "Email" with "po.subscriber@example.com"
      And I press "Subscribe"
      And wait
     Then I should see "Nice to have you on board"
    Given I am a logged in user with the "webmaster" user
     When I go to "/admin/structure/webform/manage/newsletter_subscribe/results/submissions"
      And wait
     Then I should see "po.subscriber@example.com"

  # A topic page has this form twice, in the middle and at its end.
  @check @local @development
  Scenario: Only the lower form of a topic page answers a subscription there
    Given I am an anonymous user
     When I go to "/culture"
      And I wait until the page is loaded
      And I fill in the field "#edit-email--2" with "po.lower.form@example.com"
      And I click on the element "#edit-actions-submit--2"
      And I wait until the page is loaded
     Then ".webform-confirmation" should have a count of 1
      And ".webform-confirmation" should be in the viewport
      And the field "#edit-email" should be empty
