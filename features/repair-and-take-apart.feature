Feature: Repair and take apart
  As a repairer of the unit,
  I want to replace a worn part alone and take the unit apart,
  so that the unit lasts and its materials can be separated at the end of its life.

  Traces to: IN-10, IN-11, K-07

  @SC-28 @manual
  Scenario Outline: Each wear part is replaced on its own
    Given a prototype installed in its carcass
    When a repairer replaces the <part> following the repair instructions
    Then no other part is removed except those the instructions name as giving access
    And the replacement takes at most the 15 minutes of K-07
    And the mechanism runs through a whole cycle afterwards

    Examples:
      | part                                   |
      | belt or chain of each drive            |
      | each roller                            |
      | each bearing                           |
      | each runner                            |

  @SC-29 @manual
  Scenario: The unit comes fully apart
    Given a prototype installed in its carcass
    When a maker takes it apart with the tools of the instructions
    Then every part comes off without breaking anything
    And wood, metal and plastic parts end up in separate piles
