Feature: Build the unit
  As a maker in a fablab,
  I want complete and checked build files,
  so that I can make and assemble the unit from standard sheets and off-the-shelf parts.

  Traces to: IN-07, IN-08, IN-12, K-08, K-09, K-11, K-12, K-15, R-15, R-22

  @SC-17 @automated
  Scenario: Every sheet part has its cut file
    Given the files generated from the model
    Then each sheet part has exactly one cut file in DXF or SVG

  @SC-44 @automated
  Scenario: Every made part fits a reference machine
    Given the files generated from the model
    Then each made part fits the working area of a machine of the reference fablab, as K-11 requires

  @SC-38 @automated
  Scenario: Every printed part has its print file
    Given the files generated from the model
    Then each 3D-printed part has exactly one STL file

  @SC-18 @automated
  Scenario: The sheet parts nest on few stock sheets
    Given the cut files of one unit
    When the CI nests them within the 2400 × 1200 mm per sheet of K-11
    Then they fit on at most the 2 stock sheets of K-11

  @SC-19 @automated
  Scenario: The bill of materials offers an alternative for each bought item
    Given the bill of materials generated from the model
    Then each bought item lists at least one alternative supplier or equivalent part

  @SC-20 @automated
  Scenario: No glue is used
    Given the bill of materials and the assembly instructions
    Then neither of them contains glue or adhesive

  @SC-21 @automated
  Scenario: Few tools and screw sizes are needed
    Given the bill of materials and the assembly and repair instructions
    Then they need at most the 3 tool types and the 3 screw sizes of K-08

  @SC-22 @automated
  Scenario: The unit stays within its budget
    Given the bill of materials with a price for each item
    Then the sum for one unit is at most the 300 EUR of K-12

  @SC-23 @automated
  Scenario: The build uses at least two fablab processes
    Given the bill of materials
    Then its made parts use at least two of CNC routing, laser cutting and 3D printing, as K-15 requires

  @SC-24 @automated
  Scenario: The assembly instructions cover every part
    Given the illustrated step-by-step assembly instructions and the bill of materials
    Then every made part and every bought item of the bill of materials appears in at least one step with an image

  @SC-42 @manual
  Scenario: The carcass carries the loaded unit
    Given a prototype installed in a standard carcass of the reference cabinet
    When every tray carries the design load of K-04 for the time set by the manual protocol
    Then no fixing screw has moved and the carcass bottom has not sagged permanently

  @SC-25 @manual
  Scenario: The unit installs in an empty carcass with screws only
    Given an empty standard carcass of the reference cabinet
    When a maker installs the unit following the instructions
    Then the unit is fixed with screws only and runs through a whole cycle
