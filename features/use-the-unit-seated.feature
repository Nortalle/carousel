Feature: Use the unit seated
  As a seated user in a wheelchair, or a user with limited hand function,
  I want to reach the handle, the front and the front tray from the side with one hand,
  so that I use the unit without standing, kneeling or gripping tightly.

  Traces to: IN-16, K-16, K-17, K-18, K-19, R-25, R-26

  @SC-45 @automated
  Scenario Outline: The front tray and the handle are within seated reach
    Given the model of the unit in the <cabinet> cabinet with the carcass bottom <plinth> mm above the floor
    Then the floor of the tray at the front top place lies between the 380 and 1200 mm above the floor of K-16
    And every point of the handle's path through a whole cycle lies between the 380 and 1200 mm above the floor of K-16

    Examples:
      | cabinet   | plinth |
      | reference | 100    |
      | reference | 150    |
      | smallest  | 100    |
      | smallest  | 150    |
      | largest   | 100    |
      | largest   | 150    |

  @SC-46 @automated
  Scenario Outline: The front tray is shallow enough for a side reach
    Given the model of the unit in the <cabinet> cabinet
    Then every point of the floor of the tray at the front top place is at most the 255 mm of K-19 behind the outer face of the closed front

    Examples:
      | cabinet   |
      | reference |
      | smallest  |
      | largest   |

  @SC-47 @manual
  Scenario Outline: The handle works with a closed fist
    Given a prototype whose trays carry <load>
    When the <operator> turns the handle with one closed fist through a whole cycle in each direction, without grasping, pinching or twisting the wrist
    Then the handle completes both cycles, as K-17 requires

    Examples:
      | load                                             | operator    |
      | the design load of K-04 on every tray            | tester      |
      | the design load of K-04 on the front column only | tester      |
      | the design load of K-04 on the back column only  | tester      |
      | the design load of K-04 on every tray            | seated user |

  @SC-50 @manual
  Scenario Outline: The flap works with a closed fist
    Given a prototype with the tray at the front opening at the design load of K-04
    When the <operator> opens and closes the flap with one closed fist, without grasping, pinching or twisting the wrist
    Then the flap opens and closes fully, as K-17 requires

    Examples:
      | operator    |
      | tester      |
      | seated user |

  @SC-48 @manual
  Scenario: The flap opens with a low force
    Given a prototype with its front closed and the tray at the front opening at the design load of K-04
    When a tester opens and then closes the flap, pulling or pushing with a force gauge
    Then the peak force is at most the 22.2 N of K-18

  @SC-49 @manual
  Scenario Outline: A seated user brings a tray forward, loads, unloads and removes its mat from the side
    Given a prototype installed in a carcass whose bottom is <plinth> mm above the floor
    And a seated user in a wheelchair parked parallel to the cabinet front
    When the seated user opens the flap, brings the tray farthest from the front opening forward, puts the item set by the manual protocol at the back of that tray, takes it out again, then removes the tray's mat and puts it back
    Then the seated user does all of it with one hand from the wheelchair
    And removing the mat and putting it back each take at most the 10 s of K-06

    Examples:
      | plinth |
      | 100    |
      | 150    |
