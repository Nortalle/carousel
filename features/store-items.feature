Feature: Store items
  As a user of the kitchen cabinet,
  I want the trays to hold a useful volume and weight of kitchen goods,
  so that the cabinet's inner volume is used well.

  Traces to: IN-01, IN-03, K-02, K-04, R-14, R-29

  @SC-11 @automated
  Scenario: The usable volume reaches its target
    Given the model of the unit in the reference cabinet
    When the CI sums the inner volumes of all trays, up to the height items can have on each level
    Then the sum is at least the 24 % of the reference cabinet's inner volume set by K-02

  @SC-40 @automated
  Scenario: The tray calculation shows it carries the design load
    Given the model of a tray and the material properties set in the parameters
    When the CI calculates the tray under the design load of K-04 spread over its bottom
    Then the calculated stress stays below the material limit set in the parameters

  @SC-12 @manual
  Scenario: A tray carries the design load without permanent deformation
    Given a prototype tray resting in a place of the unit
    When the design load of K-04 is spread over the tray for the time set by the manual protocol and then removed
    Then the tray returns to its unloaded shape

  @SC-13 @manual
  Scenario: The mechanism runs with every tray loaded
    Given a prototype with every tray at the design load of K-04
    When a user runs the drive through a whole cycle in each direction
    Then every tray reaches the front opening

  @SC-52 @manual
  Scenario: Items stay in a moving tray
    Given a prototype with every tray at the design load of K-04, filled with typical kitchen items up to the full item height
    When a tester runs six full cycles at the handle, as the manual protocol sets
    Then no item leaves its tray and none rests on the front wall

  @SC-14 @manual
  Scenario: A loaded tray stays in place when bumped or pulled
    Given a prototype with a tray at the design load of K-04 at the front opening
    When a tester pulls the tray toward the front and pushes it sideways with the forces set by the manual protocol
    Then the tray stays in its place and no item falls
