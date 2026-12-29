#import "../template.typ": *
= CN2 Theory Recap
== Control Plane vs. Data Plane
#table(
  columns: (1fr, 2fr, 1fr),
  [Plane], [Responsibilty], [Examples],
  [Control Plane], [Determines where packets should go], [OSPF, IS-IS, BGP],
  [Data Plane], [Forwards packets according to installed rules], [FIB, LFIB, MPLS],
  [Management Plane], [Configuration and monitoring], [SNMP, NETCONF, gNMI]
)

== OSPF

== BGP

== MPLS
Forwarding technology that allows routers to forward packets using short labels instead of performing an IP destination lookup at every hop.

For example, an ISP can support two customers who both use 192.168.1.0/24 without routing conflicts by combining MPLS with VRFs and MP-BGP.

It is mainly used in service provider networks.

=== Label Operations

#table(
  columns: (auto, 1fr),
  table.header([*Operation*], [*Description*]),
  [Push], [Add a label],
  [Swap], [Replace the top label],
  [Pop], [Remove the top label],
  [PHP], [Penultimate Hop Popping, remove the transport label one hop before the egress router],
)

=== Forwarding Tables

#table(
  columns: (auto, 1fr),
  table.header([*Table*], [*Purpose*]),
  [RIB], [Routing Information Base, contains routing information],
  [FIB], [Forwarding Information Base, contains installed IP forwarding information],
  [LIB], [Label Information Base, contains known label bindings],
  [LFIB], [Label Forwarding Information Base, contains installed MPLS forwarding instructions],
)

=== Traditional MPLS with LDP

+ The IGP calculates the shortest path.
+ LDP distributes label bindings.
+ Routers install the corresponding forwarding instructions.
+ Packets follow the IGP shortest path using MPLS labels.

A limitation of LDP is that it does not independently provide Traffic Engineering capabilities.

*IBN connection:* SR-MPLS replaces the need for LDP by distributing Segment Routing information through existing routing protocols.

=== LDP (Label Distribution Protocol)

LDP distributes MPLS label bindings between neighbouring routers.
The IGP (OSPF/IS-IS) determines the shortest path, while LDP
provides the corresponding transport labels.

- Neighbour discovery via UDP 646 (224.0.0.2)
- Session establishment via TCP 646
- Each router assigns a locally significant label to a FEC
  (Forwarding Equivalence Class) and advertises it to its neighbours.
- Label bindings are stored in the LIB and used to populate the LFIB.
- LDP follows the IGP shortest path and has no native Traffic
  Engineering capabilities.

*Example: MPLS L3VPN*

CE1 → PE1 → P1 → P2 → PE2 → CE2

- *Transport Label:* Distributed via LDP to reach the egress PE.
- *VPN Label:* Distributed via MP-BGP to identify the VPN
  forwarding context on the egress PE.

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  align: center,
  inset: 5pt,
  table.header(
    [*Router*], [*Incoming*], [*Operation*], [*Outgoing*]
  ),
  [PE1], [IP], [Push], [20, 100, IP],
  [P1], [20, 100, IP], [Swap], [30, 100, IP],
  [P2], [30, 100, IP], [Pop (PHP)], [100, IP],
  [PE2], [100, IP], [Pop], [IP],
)

The outer transport label (20, 30) changes at each hop in this
example, while the inner VPN label (100) remains unchanged throughout
the core network.

*PHP (Penultimate Hop Popping):* PE2 advertises Implicit Null
(label 3) via LDP, instructing P2 to remove the transport label.
PE2 processes the remaining VPN label and forwards the packet
towards the correct customer network.


=== MPLS L3VPN

#table(
  columns: (auto, 1fr),
  table.header([*Component*], [*Purpose*]),
  [CE], [Customer Edge router],
  [PE], [Provider Edge router],
  [P], [Provider core router],
  [VRF], [Virtual Routing and Forwarding, separate routing and forwarding tables],
  [RD], [Route Distinguisher, makes overlapping VPN prefixes unique],
  [RT], [Route Target, controls route import and export],
  [MP-BGP], [Exchanges VPN routes between PE routers],
)

An MPLS L3VPN typically uses two labels.

#table(
  columns: (auto, 1fr, 1fr, 1.5fr),
  table.header(
    [*Stack position*],
    [*Traditional MPLS*],
    [*SR-MPLS*],
    [*Purpose*],
  ),
  [Top],
  [Transport label (LDP)],
  [Node-SID (IGP)],
  [Reach the destination PE],

  [Bottom],
  [VPN label (MP-BGP)],
  [VPN label (MP-BGP)],
  [Identify the appropriate VPN forwarding context],

  [Payload],
  [IP packet],
  [IP packet],
  [Original customer packet],
)

#note("SR-TE can stack multiple segment labels above the VPN label to explicitly steer traffic through the network.") 

=== MP-BGP 
MP-BGP (Multiprotocol BGP) is an extension of BGP that allows the exchange of different address families beyond traditional IPv4 unicast.
- Supports IPv6, VPNv4, VPNv6, EVPN and others.
- Uses AFI (Address Family Identifier) and SAFI (Subsequent Address Family Identifier) to distinguish route types.
- Uses TCP port 179, like traditional BGP.
In MPLS L3VPN, MP-BGP exchanges customer routes between PE routers, including:
- RD (Route Distinguisher): Makes overlapping customer prefixes unique.
- RT (Route Target): Controls which VRFs import and export routes.
- VPN Label: Identifies the forwarding context on the egress PE.
- Next Hop: Identifies the destination PE.
#note("LDP distributes the outer transport label, while MP-BGP distributes the inner VPN label.")