---
name: tgw-networking
description: Domain knowledge for AWS Transit Gateway and Cloud WAN networking infrastructure. Use when working with TGW route tables, peering, VPC attachments, or multi-region networking.
---

# AWS Networking - Transit Gateway & Cloud WAN

Domain knowledge for AWS networking infrastructure.

## Transit Gateway Architecture

- Multi-region TGW setup: Dublin (eu-west-1), London (eu-west-2), Ohio (us-east-2), Frankfurt (eu-central-1), Sweden (eu-north-1)
- Inter-region connectivity via TGW peering attachments + accepters
- Route tables per domain: SHARED, LGIM-PROD, LGIM-NONPROD, CFFROMINSPECTION, CFTOINSPECTION, NPCFFROMINSPECTION, NPCFTOINSPECTION, FROMZIAVPN
- RAM resource shares for cross-account TGW sharing

## Route Table Patterns

- `DXG_propagation` controls whether DX Gateway routes propagate to a route table
- `ROUTES` map contains static routes pointing to specific `tgw-attach-*` IDs
- Inspection VPCs (cfinsp, npcfinsp) route traffic through firewall appliances
- CF = Centrally Firewalled, NPCF = Non-Production Centrally Firewalled

## Peering Routes

- Each region needs routes to every other region's CIDR via peering attachments
- Routes are added to relevant route tables (SHARED, LGIM-\*, CFFROMINSPECTION, etc.)
- Not all route tables get peering routes (TOINSPECTION tables typically don't)

## Cloud WAN (Future)

- Global Network → Core Network → Policy → Segments
- Segments map to route table domains (cf, npcf, shared, prod, nonprod, lgimprod, lgimnonprod, lgimshared, zscalar)
- TGW peerings connect Core Network to existing TGWs
- Policy tables + associations link TGW attachments to Core Network

## Key Dependencies

- VPC routing depends on VPC attachments existing (tgw-attach-\* IDs)
- DX Gateway resources depend on TGWs existing
- Cloud WAN depends on TGWs + route tables existing
- Inspection routes reference specific inspection VPC attachment IDs (hardcoded key lookups)
