= Network Programmability

== Control Plane vs. Data Plane

- *Control Plane:* Discovers network topology, calculates best paths using routing protocols and populates forwarding tables.
- *Data Plane:* Processes incoming packets, reads headers, performs table lookups and executes forwarding actions.
- *Longest Prefix Match (LPM):* Selects the most specific matching prefix (e.g. /24 over /16).

== P4

*P4 (Programming Protocol-Independent Packet Processors)* is a domain-specific language for programming the data plane of network devices.

- Defines custom packet headers, parsing, forwarding and packet modifications.
- Enables new protocols without requiring hardware changes on supported devices.
- SDN programs the control plane, while P4 defines data plane behaviour.

*PISA (Protocol Independent Switch Architecture):*

+ *Parser:* Extracts packet headers.
+ *Ingress Pipeline:* Performs match-action lookups and forwarding decisions.
+ *Traffic Manager:* Handles buffering, queuing and scheduling.
+ *Egress Pipeline:* Performs additional packet modifications.
+ *Deparser:* Reassembles outgoing packets.

*Match-Action Tables:* Match packet header fields (exact, LPM, ternary) and execute corresponding actions (forward, drop, modify headers). P4 defines the table structure, while the control plane populates entries.

== Sustainable Networking

Goal: Measure and optimize the environmental impact of network paths using programmable data planes.

- *HEI (Hop Efficiency Indicator):* Combines environmental metrics (power consumption, energy mix, throughput) of a single device. Periodically calculated in the control plane.
- *PEI (Path Efficiency Indicator):* Aggregates HEIs along an entire network path. Calculated in the data plane during forwarding.

*Aggregation approaches:*

- *Centralized collection:* High processing overhead, record correlation and topology tracking required.
- *Per-hop collection:* Each hop adds information to the packet, causing growing packet sizes and potential MTU issues.
- *In-network aggregation:* Each hop updates an existing aggregate value. Constant header size, reduced processing overhead and immediate results.

== IOAM

*IOAM (In Situ Operations, Administration and Maintenance)* enables in-band network telemetry (INT) by collecting information directly inside packets.

*IOAM Aggregation Trace Option* uses the IPv6 Hop-by-Hop Options extension header in the presented implementation.

Conceptual Overview:
+ *Encapsulating node:* Initializes IOAM fields.
+ *Transit nodes:* Update the aggregate with their local HEI.
+ *Decapsulating node:* Updates the aggregate, removes IOAM fields and exports the PEI.

*Proof of Concept:*
- P4: Programmable packet processing.
- BMv2: P4 software reference switch.
- Mininet: Virtual network environment.

*Limitations:* IPv6 only, synthetic metrics, limited hardware support and additional path recording required.

*Future application:* Sustainability-aware routing based on PEI values.