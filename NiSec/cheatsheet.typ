#import "../template-cheatsheet.typ": *
#show: cheatsheet.with(title: "NiSec", orientation: "landscape")

// Scale every text style by 6/5 for this file only (5pt body -> 6pt).
#show text: it => context {
  set text(size: text.size * 1.2)
  it
}

= Introduction
== CIA Triad
- #keyword("Confidentiality", body: [adversary cannot access sensitive data])\
- #keyword("Integrity", body: [adversary cannot tamper data])
- #keyword("Availability", body: [adversary cannot deny/stop services])

*Additionally:*

- #keyword("Authenticity", body: [adversary cannot claim to be someone else])
- #keyword("Accountability/Non-repudiation", body: [actions can be traced to actor])

= Crypto

= QKD

= IPSec

= DNSSec

= NAC

= Firewalls

= IDS

= IoT

= Wi-Fi and LoRa
