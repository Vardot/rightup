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
      | Studios  | /studios  |
      | Podcasts | /podcasts |
      | Search   | /search   |

  # When it saves a page, Canvas keeps only the block settings that it knows. The
  # story a homepage list starts with is therefore part of the view, and every
  # list still shows its own stories after a publish.
  @slow @flaky @check @local @development
  Scenario: the homepage publishes after an edit, and each list keeps its own stories
     When I open the "Home" Canvas page in the editor
      And I open the "Patterns" tab in the Canvas Library
      And I insert the "Feature Highlight" pattern from the Canvas Library
      And I publish the Canvas page changes through the editor
     Then I am an anonymous user
      And I go to "/home"
      And wait
      And I should see "Reporting Standards"
      And I should not see "The website encountered an unexpected error"
      And the "top story" should list these stories, in order:
        | The Architecture of Unease: How Brutalism Became Beautiful Again |
      And the "top side stories" should list these stories, in order:
        | Fen & Marble Reveal First Look at Rotterdam Flagship              |
        | Milan Design Week Opens With Record Number of Independent Studios |
      And the "top story pair" should list these stories, in order:
        | A Danish Lighting Brand Just Reissued Its Most Controversial Chair |
        | What Fen & Marble Actually Use to Pitch New Clients                |
      And the "top stories list" should list these stories, in order:
        | Arclight Studio Unveils New Identity for Nordic Airline      |
        | Renzo Vidal Premieres Short Film Honoring Late Mentor        |
        | Bloom & Ash, Kiro Tanaka, and Lea Wren Launch New Collective |
        | See Fen & Marble's Surprise Pop-Up With Local Ceramicists    |
        | Arclight Studio Announce Fall Exhibition                     |
      And the "home latest stories" should list these stories, in order:
        | Why More Studios Are Sketching by Hand Again               |
        | Inside the Gallery Show Built Entirely From Borrowed Light |
        | A Type Foundry Built From Overlapping Shapes               |
        | A Community Center Built From Color-Blocked Voids          |
        | The Typography Manual Every Junior Designer Still Reads    |
        | The Museum That Became Its Own Archive                     |
      And the "more featured stories" should list these stories, in order:
        | A Type Foundry Built From Overlapping Shapes  |
        | The Museum That Became Its Own Archive        |
        | The Concert Hall Reshaping What a Roof Can Do |
      And the "on display" should list these stories, in order:
        | A Photographer's 10-Year Study of Ceremony and Color in West Africa |
        | The Documentary Series Turning Manual Labor Into Still Life         |
        | A Facade System Built Entirely From Salvaged Material               |
        | A Concrete Institute Built to Age on Purpose                        |
