@regression @any @content
Feature: Frontend Webform - Messages of the contact form
      As a site visitor
      I want to see at the fields what is missing, and that my message was sent
      So that I can finish the form without searching the page.

  # Drupal checks the form, not the browser, so every wrong field shows its error
  # at once. No list of all errors stands above the page.
  @check @local @development
  Scenario: An empty contact form shows its errors at the fields only
    Given I am an anonymous user
     When I go to "/contact-us"
      And wait
      And I press "Submit Form"
     Then ".invalid-feedback" should have a count of 9 within 20 seconds
      And I should see "First Name field is required."
      And I should see "Please agree to the Terms of Service and the Privacy Policy."
      And I should not see "9 errors have been found"
      And ".alert" should have a count of 0
      And "[name='name[first]']" should be focused within 5 seconds
      And "[name='name[first]']" should be in the viewport

  # The thank-you text stands in the place of the form, below the start of the page.
  # The placeholder names the email field, as the newsletter form has an "Email" too.
  @check @local @development
  Scenario: The visitor sees that the contact form was sent
    Given I am an anonymous user
     When I go to "/contact-us"
      And wait
      And I fill in "First Name" with "Test"
      And I fill in "Last name" with "Tester"
      And I fill in "Company name" with "Example Organization"
      And I select "Technology" from "industry"
      And I select "United States" from "country"
      And I fill in "Enter your business email address" with "visitor@example.com"
      And I fill in the international phone number with "+14155552671"
      And I fill in "Subject" with "Automated test inquiry"
      And I check "agreement"
      And I press "Submit Form"
     Then ".webform-confirmation" should be visible within 20 seconds
      And I should see "Thank you for contacting us."
      And ".webform-confirmation" should be in the viewport within 5 seconds
