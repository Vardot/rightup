@regression @any @content
Feature: Quality - Search engines
      As a site owner
      I want every main page to have a description, a picture and its full address
      So that search engines and shared links show the right text and page.

  @check @local @development @staging @production
  Scenario Outline: Check that the <page> page has a description and its full address
    Given I am an anonymous user
     When I go to "<path>"
      And wait
     Then the element "meta[name='description']" with the attribute "content" and the value containing "<text>" should exist
      And the element "link[rel='canonical']" with the attribute "href" and the value containing "://" should exist

    Examples:
      | page         | path          | text                                   |
      | home         | /             | Design news before it's polished       |
      | architecture | /architecture | Buildings and the ideas behind them    |
      | podcasts     | /podcasts     | Every show from The Rightup            |
      | newsletter   | /newsletter   | One email a week from The Rightup      |
      | about us     | /about-us     | an independent magazine about design   |
      | contact us   | /contact-us   | a question, a pitch, a correction      |
      | search       | /search       | Search the stories, podcasts and pages |

  @check @local @development @staging @production
  Scenario Outline: Check that a shared link of the <page> page shows its picture
    Given I am an anonymous user
     When I go to "<path>"
      And wait
     Then the element "meta[property='og:image']" with the attribute "content" and the value containing "<picture>" should exist

    Examples:
      | page     | path      | picture                        |
      | home     | /         | cantilevered-concrete-building |
      | podcasts | /podcasts | podcast-microphone-mark        |
      | about us | /about-us | sound-wave-portrait            |
