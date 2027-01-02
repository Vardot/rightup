@regression @any @content
Feature: Frontend Pages - News Listing Page
      As a site visitor
      I want to see the news listing page
      So that I can browse the articles.

  @check @local @development @staging @production
  Scenario: Check that the news listing page loads correctly
    Given I am an anonymous user
     When I go to "/news"
      And wait
     Then I should not see "Page not found"
      And I should see "The Architecture of Unease: How Brutalism Became Beautiful Again"

  @check @local @development @staging @production
  Scenario: Check that the news listing page shows articles
    Given I am an anonymous user
     When I go to "/news"
      And wait
     Then I should see "The Architecture of Unease: How Brutalism Became Beautiful Again"

  @check @local @development @staging @production
  Scenario: Check that an article page loads with breadcrumbs
    Given I am an anonymous user
     When I go to "/news/architecture-unease-how-brutalism-became-beautiful-again"
      And wait
     Then I should see "The Architecture of Unease: How Brutalism Became Beautiful Again"
      And I should see "Home"

  @check @local @development @staging @production
  Scenario: Check that an article page has the main navigation
    Given I am an anonymous user
     When I go to "/news/architecture-unease-how-brutalism-became-beautiful-again"
      And wait
     Then I should see "Architecture"
      And I should see "Podcasts"

  @check @local @development @staging @production
  Scenario: Check that an article page puts the author and Share on one row
    Given I am an anonymous user
     When I go to "/news/architecture-unease-how-brutalism-became-beautiful-again"
      And wait
     Then I should see "Chiara Romano"
      And I should not see "By Chiara Romano"
      And the "Chiara Romano" byline and the Share links should sit on one row

  @check @local @development @staging @production
  Scenario: Check that the author of an article leads to the page of the author
    Given I am an anonymous user
     When I go to "/news/architecture-unease-how-brutalism-became-beautiful-again"
      And wait
      And I click "Chiara Romano"
      And wait
     Then I should see "Chiara Romano" in the "h1" element

  @check @local @development @staging @production
  Scenario: Check that an article page shows the caption of its image
    Given I am an anonymous user
     When I go to "/news/architecture-unease-how-brutalism-became-beautiful-again"
      And wait
     Then I should see "Habitat 67, Montreal. Photo: Editorial Archive"

  @check @local @development @staging @production
  Scenario: Check that the page of an author carries the name of the author
    Given I am an anonymous user
     When I go to "/author/2"
      And wait
     Then I should see "Sana Kovač" in the "h1" element
      And the page title should contain "Sana Kovač"

  @check @local @development @staging @production
  Scenario: Check that a news post is not saved until it is given a category
    Given I am a logged in user with the "Content editor" user
     When I go to "/node/add/news"
      And I fill in "Title" with "A Pop-Up on the Night Tram"
      And I fill in the field "#edit-field-description-0-value" with "One tram, nine makers, a single route."
      And I try to save the content
     Then saving should be refused because "Categories" is required

  @check @local @development @staging @production
  Scenario: Check that a news post is not saved until it is given a picture
    Given I am a logged in user with the "Content editor" user
     When I go to "/node/add/news"
      And I fill in "Title" with "A Pop-Up on the Night Tram"
      And I fill in the field "#edit-field-description-0-value" with "One tram, nine makers, a single route."
      And I select "Culture" from "Categories"
      And I try to save the content
     Then saving should be refused because "Featured image" is required
