---
title: "Admission Is Not Authorization: Cross-Association Attacks on 5G N2 Signaling"
excerpt: >-
  A 5G core admits each next generation NodeB (gNB) association through NGSetup before processing operational NG Application Protocol (NGAP) signaling. Admission, however, does not establish authority over the UE, session, mobility, or node state referenced by later messages. This gap matters when multiple gNB associations share an Access and Mobility Management Function (AMF) but remain independent authorization principals. Prior work has not systematically examined this N2 authorization boundary.
collection: research
image: "/images/n2fbs.png"
layout: single
date: 2027-05-23
author_profile: false
tags:
  - 5G-Core
  - Cellular-Networks
  - Network-Security
  - NGAP
pub_tags:
  - 5G-Core-Security
  - NGAP
  - N2-Signaling
---

## Abstract

A 5G core admits each next generation NodeB (gNB) association through NGSetup before processing operational NG Application Protocol (NGAP) signaling. Admission, however, does not establish authority over the UE, session, mobility, or node state referenced by later messages. This gap matters when multiple gNB associations share an Access and Mobility Management Function (AMF) but remain independent authorization principals. Prior work has not systematically examined this N2 authorization boundary.

We introduce N2AuthSpec, which defines two foundational authorization boundaries and formalizes the corresponding attacker behaviors: signaling before admission at B0, and operations outside an admitted association's authority at B1. We then develop N2AuthBench, a specification derived benchmark that evaluates these conditions across five protected state scopes using a common runtime oracle.

Evaluation of Open5GS, OAI 5GC, and free5GC reveals 42 authorization violations. Seventeen configurations disrupt UE state, user plane connectivity, or the AMF process. Radio experiments with a COTS UE reproduce the UE and user plane effects over a physical link. The violations arise because authorization checks are scattered across NGAP handlers rather than enforced by a common rule that binds each operation to its source association, selected state, and active procedure grants.
