Feature: Use the front and the trays
  As a user of the kitchen cabinet,
  I want to open the flap and take out a tray,
  so that I reach the items and can clean the trays.

  Traces to: IN-04, IN-06, K-06, R-21

  @SC-15 @manual
  Scenario: The front flap opens and closes
    Given a prototype installed in a carcass with its top flap closed
    When the user opens the flap and closes it again
    Then the open flap gives access to the front top tray and rests on its stays, and the closed flap lines up with the fixed front

  @SC-16 @manual
  Scenario: A tray comes out and goes back without tools
    Given a prototype with an empty tray at the front opening
    When the user removes the tray and then puts it back, without tools
    Then each of the two actions takes at most the 10 s of K-06
    And the mechanism runs through a whole cycle afterwards
