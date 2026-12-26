Feature: Check and publish
  As a maker,
  I want every release checked automatically and published with its documentation,
  so that anyone can see, download, build and modify the design.

  Traces to: IN-12, IN-14, IN-15, K-13, K-14, R-11, R-19

  @SC-30 @automated
  Scenario: Printed parts are closed meshes
    Given the STL files generated from the model
    Then every STL file is a closed manifold mesh

  @SC-31 @automated
  Scenario: The bill of materials comes from the model
    Given the model of the unit
    When the CI generates the bill of materials
    Then every part of the model appears in it with its quantity, and nothing else does

  @SC-32 @automated
  Scenario: Images and the animation are rendered
    Given the model of the unit
    When the CI renders it
    Then it produces images of the unit and an animation of a whole cycle

  @SC-33 @automated
  Scenario: The site shows the current release
    Given the project site built for a release
    Then it shows the animation, a 3D view of the unit and download links to the files of that release

  @SC-34 @automated
  Scenario: Each release has an Open Know-How manifest
    Given a release
    Then it contains an Open Know-How manifest that names the project, its licences and its files

  @SC-41 @automated
  Scenario: The 3D view keeps the shape of the model
    Given the STL files and the GLB files converted from them for the site
    Then each GLB file has the same bounding box as its STL file, within the tolerance set by the test strategy

  @SC-43 @automated
  Scenario: Every file declares its licence
    Given the repository at a release
    When the CI runs the REUSE lint
    Then every file has a declared licence and the lint passes

  @SC-35 @manual
  Scenario: Each release meets DIN SPEC 3105-1
    Given a release and the checklist of K-13
    When a reviewer checks the release against the checklist
    Then every item of the checklist is met
