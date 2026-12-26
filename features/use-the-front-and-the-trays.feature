Feature: Use the front and the trays
  As a user of the kitchen cabinet,
  I want to open the flap and take out a tray's mat,
  so that I reach the items and can clean the trays.

  Traces to: IN-04, IN-06, K-06, R-16, R-21, R-34

  @SC-15 @manual
  Scenario: The front flap opens and closes
    Given a prototype installed in a carcass with its top flap closed
    When the user opens the flap and closes it again
    Then the open flap gives access to the front top tray and rests on its stays, and the closed flap lines up with the fixed front

  @SC-16 @manual
  Scenario: A tray's mat comes out and goes back without tools
    Given a prototype with the flap open and an empty tray at the front opening
    When the user removes the tray's mat and then puts it back, without tools
    Then each of the two actions takes at most the 10 s of K-06
    And the refitted mat lies flat on the tray floor, under the front lugs
    And the mechanism runs through a whole cycle afterwards, with the mat still flat

  @SC-53 @manual
  Scenario: A spill is wiped from a tray in place
    Given a prototype with the flap open, an empty tray at the front opening and its mat taken out
    And a test liquid set by the manual protocol spilled on the tray floor and against its side walls
    When the user wipes the tray with a cloth, without tools and without taking the tray out
    Then no liquid is left on the tray, around its lugs or in its joints
    And the tray's finish shows no mark of the liquid after it dries
