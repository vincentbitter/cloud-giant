---
title: Domain Name
description: Register domains for your customers via a registrar, or become one yourself.
icon: lucide/link-interlocked
status: plan
---

# Domain Name

A domain name provides a readable address for a website, email service, or other internet service. A customer chooses a name and a top-level domain (TLD), such as `.com` or `.org`, and the provider registers it on the customer's behalf.

Registration is both a reseller and administrative service. The provider must interact with a [domain name registry](../networking/domain-name-registry.md) or, more commonly, an accredited registrar, while keeping the customer's ownership, contact, DNS, and renewal information accurate.

## Registrar Strategy

There are many generic TLDs and country-specific TLDs, each with its own registry and fees. Becoming an accredited registrar for every TLD is unrealistic for most providers.

A provider can become a registrar for a selection of common or strategically relevant TLDs, such as the generic domains customers buy most often or the country-specific domains in markets where the provider is active. Domains outside that selection can be sold by reselling another registrar's products. This combination keeps direct control over the most valuable registrations while avoiding the cost of becoming accredited everywhere.

Registries may require a provider to meet minimum company age and annual revenue thresholds before they become eligible to become a registrar for a TLD. These thresholds differ by registry and protect more established providers while limiting the number of registrars in the market.

Only a domain specialist with a global customer base is likely to consider becoming a registrar for a very broad range of TLDs. Even then, the eligibility requirements and fees for each TLD are difficult to recover with limited registration volume, especially when many domains are sold at low margins.

## DNS and Related Services

The domain is registered in the DNS hierarchy, but [DNS](dns.md) is a separate service. After registration, the customer may use the provider's DNS servers or delegate the domain to servers supplied by another provider. The domain's authoritative name servers determine where DNS records are published.

Domains are often sold alongside [webhosting](webhosting.md) and [mailboxes](mailbox.md).

## Strategic Recommendations

**New provider, limited budget**: Start as a registrar reseller. Focus on a small set of popular TLDs and offer DNS via the [control panel](../software/control-panel.md).

**Growing provider**: Broaden your offering by signing up as a reseller with bigger registrars, that do have more TLDs available.

**Large provider**: Becoming an accredited registrar can reduce costs, but only when registration volume and revenue justify the fees and the provider meets the registry's company age and revenue thresholds.

**Specialist**: Margins are small, but it is possible to become one of the few companies that make a living out of domain names only. Try to contract the top 80% TLD registries, setup stable DNS servers, offer competitive pricing by building a custom [control panel](../software/control-panel.md), and spend a lot of money on world-wide marketing campaigns. Don't expect this one to be easy, as you'll need a lot of patience and deep pockets.
