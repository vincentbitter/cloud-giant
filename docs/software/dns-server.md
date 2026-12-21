---
title: DNS Server
description: Host DNS zones and answer queries for customer domains.
icon: lucide/milestone
status: plan
---

# DNS Server

DNS server software hosts zone data and answers queries for the domains it serves. For a hosting provider, authoritative DNS servers publish the records customers configure for their domains. DNS servers can also function as an internal DNS in cloud environments.

A customer-facing [control panel](control-panel.md) can let customers create and update records, while the DNS server software serves the resulting zone data.

## Server Groups

Multiple DNS server instances can serve the same zones for resilience. Their zone data must remain consistent, and each public authoritative server needs a reachable address. The [DNS service setup](../services/dns.md) covers deploying servers and assigning them to a customer offering.
