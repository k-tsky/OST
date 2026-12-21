#import "../template.typ": *
= Introduction
== Intent definition
A set of operational goals (that a network should meet) and outcomes (that a network is supposed to deliver) defined in a declarative manner without specifying how to achieve or implement them.

*Example:* Serve spaghetti with tomato sauce (the recipe would be how)

*IBS (Intent-Based System)*: A system that supports management functions that can be guided using intent. (e.g Cisco Catalyst Center, Arista CloudVision)

=== How to define an intent
#example[
  + Describe a goal or objective
    - Give the result you want to achieve
    - Do not say how you want to make it happen
  + High-Level and Abstract
    - Use natural and easy to understand human language
    - They don't require deep network knowledge
  + Declarative
  + Business-oriented

]

#grid(
  columns: (auto, auto),
  gutter: 2em,
  [
    *What (intent)*
    - Ensure reliable network access for customers XY's London office to their corporate network.
    - Prioritize traffic fro the 'zoom' application
    - Only allow secure connections to bad-site.com
    - 
  ],
  [
    *How*
    #align(center, image("img/intent_how.png", width: 90%))
  ],
)

=== Intent Functionality
// TODO: Add content from practice exam

#grid(
  columns: (auto, auto),
  gutter: 2em,
  [
    ==== Intent fulfillment
    - *Intent Orchestration*
      - Executes configuration and provisioning steps
      - Driven by Translation: Uses actions determined in the intent translation phase
      - Network-Wide: Coordinates changes across the entire network
      - Tools: Network Automation, SDN-Controllers, Kubernetes Operators, etc.
    - *Intent Translation*
      - Translates intent into actionable requests for network systems
        - Interface between user and network
        - Network configuration, provisioning steps, etc.
      - Optimization: Doesn't just break down intent into policies/actions
      - Tools: Algorithms that learn and improve over time
    - *Intent Ingestion and User Interaction*
      - Intuitive Workflows: Guide user with the intent definition
      - Adaptive Systems: Learning user intent for the future
      - Tools: LLM, UI, API, etc.
  ],
  [
    ==== Intent assurance
    - *Abstraction, Aggregation, Reporting*
      - Abstraction/Aggregation: Processes raw data into meaningful information for user
      - Reporting: Communicates assurance results to users
      - Tools: Software, Algorithm and UI Skills may be beneficial
    - *Intent Compliance Actions*
      - Corrective Actions:
        - Triggered by intent drift
        - Aims to restore network compliance/intent resolution 
        - Reporting/Alerting
        - Tools for reaction/modifications
      - Tools: Software/Algorithms
    - *Intent Compliance Assessment*
      - Compares actual vs. intended behavior
        - Continuous verification of intent fulfillment
        - Aggregates and analyzes observation data
        - Identifies deviations from intent over time and its impact
          - So-called _Intent Drifts_
        - Learning/Optimization
      - Tools: Data Analysis, Algorithms
    - *Monitoring*
      - Observes network behavior
        - Event performance
        - Performance analysis
        - Data gathering
      - Tools: gNMI, YANG-Push, IPFIX, Syslog, BMP, etc
  ],
)