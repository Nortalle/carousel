Feature: Move safely
  As a user, or a child near the open cabinet,
  I want the moving parts to leave no gap that can trap a finger,
  so that operating the unit cannot pinch or crush a finger.

  Traces to: IN-06, IN-12, IN-13, K-05, R-01, R-13, ADR-0023

  @SC-08 @automated
  Scenario Outline: Every closing gap stays wide enough during each motion
    Given the model of the unit in the <cabinet> cabinet
    When the <motion> runs through its whole travel
    Then at every sampled position each gap that closes between a moving part and another part is at least the 25 mm of K-05, or lies outside the reach zone set in the parameters

    Examples:
      | cabinet   | motion                           |
      | reference | column step                      |
      | reference | top transfer                     |
      | reference | bottom transfer                  |
      | reference | opening and closing of the flap |
      | reference | removal and refitting of a tray  |
      | reference | handle                           |
      | smallest  | column step                      |
      | smallest  | top transfer                     |
      | smallest  | bottom transfer                  |
      | smallest  | opening and closing of the flap |
      | smallest  | removal and refitting of a tray  |
      | smallest  | handle                           |
      | largest   | column step                      |
      | largest   | top transfer                     |
      | largest   | bottom transfer                  |
      | largest   | opening and closing of the flap |
      | largest   | removal and refitting of a tray  |
      | largest   | handle                           |

  @SC-09 @automated
  Scenario Outline: No moving parts collide during each motion
    Given the model of the unit in the <cabinet> cabinet
    When every motion of a whole cycle, the opening and closing of the flap and the removal and refitting of a tray run through their travel
    Then at every sampled position no two parts intersect

    Examples:
      | cabinet   |
      | reference |
      | smallest  |
      | largest   |

  @SC-10 @manual
  Scenario Outline: The mechanism does not jam
    Given a prototype whose trays carry <load>
    When a user runs the drive through the number of whole cycles set by the manual protocol, in each direction
    Then no motion stops before its end and no tray catches on another part

    Examples:
      | load                                             |
      | the design load of K-04 on every tray            |
      | the design load of K-04 on the front column only |
      | the design load of K-04 on the back column only  |
      | nothing                                          |

  @SC-39 @manual
  Scenario: The prototype's closing gaps pass a 25 mm gauge
    Given a prototype installed in a carcass with the top flap open and the handle lock held released by the tester
    When a tester runs every motion slowly and offers a 25 mm gauge to each closing gap within reach
    Then the gauge passes every gap within reach without being clamped, as K-05 requires

  @SC-51 @manual
  Scenario: Nothing moves while the cabinet is open
    Given a prototype installed in a carcass with the top flap open
    When a tester applies 40 N at the handle grip in each direction, then pushes the tray at the front top place and each transfer, at the part that moves the tray, by hand
    Then the handle does not turn and no tray, column or transfer moves, as ADR-0023 requires
