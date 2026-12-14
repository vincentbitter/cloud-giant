---
title: Client Portal
description: Every provider needs a client portal for orders, billing, and tickets. Pick a commercial licensed, open-source, or custom-built.
icon: lucide/users
status: plan
---

# Client Portal

A client portal handles the business relationship: ordering services, managing subscriptions, billing and invoices, support tickets, and optionally datacenter services like remote hands or physical access. Every provider needs one.

## Obtaining a Client Portal

| Option                    | Pros                                              | Cons                                                          | Hosting             |
| ------------------------- | ------------------------------------------------- | ------------------------------------------------------------- | ------------------- |
| **Commercial (Licensed)** | Ready day one, secure, support, customers know it | Recurring license fees, limited customization, vendor lock-in | Self-hosted or SaaS |
| **Open-Source (FOSS)**    | No license fees, maintained by community          | No SLA or support, security on you                            | Self-hosted         |
| **Custom-Built**          | No license fees                                   | High upfront and maintenance costs                            | Self-hosted         |

## Hosting Requirements

- **Self-hosted**: Requires a webhosting account with database.
- **SaaS** (commercial only): Some vendors offer hosted versions of their client portal — no separate hosting needed and guaranteed uptime, but higher monthly cost.

## Strategic Recommendations

**New provider, limited budget**: Start with a commercial self-hosted client panel. Lowest time-to-revenue and costs for a small company. If you do not have a webserver and database, buy a SaaS license.

**Growing provider**: Evaluate license costs at scale. If you have dev capacity, migrate to FOSS or custom to eliminate per-customer fees.

**Large scale / unique workflows**: Custom becomes viable when license fees exceed development amortization, and to avoid vulnerabilities.
