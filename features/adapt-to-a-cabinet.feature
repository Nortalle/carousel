Feature: Adapt to a cabinet
  As a maker,
  I want to adapt the unit to my cabinet and my sheets by changing parameters,
  so that I do not redraw parts.

  Traces to: IN-09, IN-12, K-10, R-12

  @SC-26 @automated
  Scenario Outline: The model builds and passes its checks for each cabinet of the range
    Given the parameter file of the <cabinet> cabinet, <width> mm wide, <depth> mm deep and <height> mm high, with <side> mm side panels
    When the CI builds the model with OpenSCAD warnings treated as errors
    Then the build ends without error or warning
    And every size-dependent automated scenario listed in the overview passes for this cabinet
    And the unit fits inside the carcass

    Examples:
      | cabinet   | width | depth | height | side |
      | reference | 600   | 560   | 720    | 18   |
      | smallest  | 400   | 460   | 720    | 16   |
      | largest   | 900   | 590   | 800    | 19   |

  @SC-37 @automated
  Scenario Outline: A parameter outside the range stops the build
    Given the parameter file of the reference cabinet with the <parameter> set to <value>
    When the CI builds the model
    Then the build stops with an assertion message naming the <parameter>

    Examples:
      | parameter             | value  |
      | carcass width         | 390 mm |
      | carcass width         | 910 mm |
      | carcass depth         | 450 mm |
      | carcass height        | 810 mm |
      | side panel thickness  | 15 mm  |

  @SC-27 @automated
  Scenario Outline: The real sheet thickness sets the joints
    Given the parameter file of the reference cabinet with a real sheet thickness of <real> mm for the <nominal> mm sheets
    When the CI generates the cut files
    Then every slot cut for those sheets is the real thickness plus the clearance set in the parameters

    Examples:
      | nominal | real |
      | 18      | 17.1 |
      | 18      | 18.1 |
      | 12      | 11.5 |
      | 12      | 12.5 |
