Feature: Bring a tray to the front
  As a user of the kitchen cabinet,
  I want to bring any tray to the front opening by hand,
  so that I reach stored items without reaching to the back of the cabinet.

  Traces to: IN-02, K-01, K-03, R-03, R-24

  @SC-01 @automated
  Scenario Outline: The fixed cycle brings every tray to the front top place
    Given the model of the unit with 4 places a column and 6 trays
    And tray <tray> starts in the place farthest from the front top place
    When the drive runs whole cycles in the shorter direction
    Then tray <tray> reaches the front top place within the k − 1 = 3 cycles of ADR-0020

    Examples:
      | tray |
      | 1    |
      | 2    |
      | 3    |
      | 4    |
      | 5    |
      | 6    |

  @SC-36 @automated
  Scenario: Each cycle returns the empty places to their start
    Given the model of the unit with the front bottom and back top places empty
    When the drive runs one whole cycle
    Then the front bottom and back top places are empty again

  @SC-02 @automated
  Scenario: Turning the drive backwards reverses the cycle
    Given the model of the unit after one cycle in the forward direction
    When the drive runs one cycle backwards
    Then every tray is back in the place it started from

  @SC-03 @manual
  Scenario Outline: Any tray reaches the front opening in time
    Given a prototype whose trays carry <load>
    And the chosen tray in the place farthest from the front opening
    When a user brings the chosen tray to the front opening by hand, turning the shorter way
    Then the measured time is at most the 70 s of K-01

    Examples:
      | load                                             |
      | the design load of K-04 on every tray            |
      | the design load of K-04 on the front column only |
      | the design load of K-04 on the back column only  |

  @SC-04 @manual
  Scenario Outline: The handle force stays low with every tray loaded
    Given a prototype with every tray at the design load of K-04, <placed>
    When a user runs the drive through a whole cycle in each direction
    Then the peak force measured at the handle with a force gauge is at most the 20 N of K-03

    Examples:
      | placed                                   |
      | spread evenly over each tray             |
      | in a row against the front wall of each tray |

  @SC-05 @manual
  Scenario Outline: The handle force stays low with uneven loads
    Given a prototype whose front column trays carry <front> and whose back column trays carry <back>
    When a user runs the drive through a whole cycle in each direction
    Then the peak force measured at the handle with a force gauge is at most the 20 N of K-03

    Examples:
      | front                        | back                         |
      | the design load of K-04      | nothing                      |
      | nothing                      | the design load of K-04      |
