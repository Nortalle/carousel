Feature: Hold a tray at the front
  As a user of the kitchen cabinet,
  I want the tray at the front opening to stay put while I load or unload it,
  so that items do not move away from my hands.

  Traces to: IN-03, IN-05, R-24

  @SC-06 @manual
  Scenario Outline: The unit does not drift while a tray is loaded or unloaded
    Given a prototype with a tray at the front opening
    And the other trays loaded with <load>
    And the user has let go of the handle
    When the user puts the design load of K-04 on the front tray, then takes it off
    Then no tray moves

    Examples:
      | load                                        |
      | the design load of K-04 on every tray       |
      | the design load of K-04 on the back column only |
      | nothing                                     |

  @SC-07 @manual
  Scenario: A tray at the front opening can be loaded and unloaded
    Given a prototype with an empty tray at the front opening and the front open
    When the user puts kitchen goods of the design load of K-04 on it and takes them off
    Then every item goes on and comes off through the front opening without touching the carcass
