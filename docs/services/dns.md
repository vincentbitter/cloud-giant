---
title: DNS
description: Offer DNS as a standalone service or include it with webhosting and cloud services.
icon: lucide/milestone
status: plan
---

# Domain Name System (DNS)

DNS connects names to the information needed to reach internet services. Websites use it to find servers, email uses it to find mail servers, and applications use it to locate other services. A reliable DNS service is therefore important even when it generates little direct revenue.

Customers can buy DNS as a standalone service or receive it as part of another product. Most domain registrars include basic DNS, so customers have little reason to pay separately unless your service offers advantages such as reliability, ease of management, or a strong reputation.

## Service Offerings

| Offering                     | Customer need                                                                          | Provider considerations                                                                                                                                                         |
| ---------------------------- | -------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Included with webhosting** | Manage the domain and records needed for a website and email.                          | Customers expect basic DNS to be included. Hosting it alongside the website is inexpensive, while a central DNS service can simplify management across many webhosting servers. |
| **Standalone DNS**           | Manage DNS independently of a domain registrar or hosting provider.                    | Basic DNS is difficult to sell on price alone. Reliability, management features, and reputation can help distinguish the service.                                               |
| **Cloud DNS**                | Connect cloud services using public names or private names within a cloud environment. | Public DNS needs internet-reachable name servers. Private DNS should only be available to the appropriate cloud networks.                                                       |

Domain registration and DNS are separate services: a customer can register a [domain name](domain-name.md) with one provider and use another provider's DNS. For public DNS to work, the domain must be delegated to the chosen authoritative name servers through its registrar.

## Zones and Records

A DNS zone contains records for a domain or part of a domain. Customers manage those records through a [control panel](../software/control-panel.md); the name servers then answer queries using the zone's configuration.

## Hosting and Reliability

DNS uses relatively few resources, but name servers still need sufficient capacity and network connectivity to answer queries. A server outage, connectivity problem, or incorrect record can affect every service that depends on the affected zones.

Running DNS on a webhosting server keeps a small deployment simple, but shares its failure risks. Separating DNS from webhosting makes it easier to serve zones for many servers and maintain DNS independently. Multiple authoritative name servers in different locations can improve resilience against server, network, or site failures, provided the zone data is kept consistent. Load balancers and floating IPs can also help address individual failures, but do not replace independent infrastructure.

Highly available DNS alone does not make a website or application highly available: the destination service and its network must also be reachable. For private DNS, availability and access to the relevant cloud network matter instead of public internet reachability.

## Strategic Recommendations

**New provider, limited budget**: Include basic DNS with webhosting and keep the deployment simple. Monitor it carefully, because an outage can affect customers' websites and email.

**Growing provider**: Consider centralizing DNS as the number of webhosting servers increases. Separate name servers and locations can reduce shared failure risks, but add infrastructure and operational costs.

**Cloud or specialist provider**: Offer public DNS for internet-facing services and private DNS for internal cloud names where needed. A standalone offering needs dependable operation and convenient management to compete with free registrar-provided DNS.

## How to setup

To setup a DNS service, ensure you have a VPS or Dedicated server available and install a [DNS server](../software/dns-server.md) on it. Allow customers to sign up via a [client portal](../software/client-portal.md), and configure their DNS zones via a webhosting or cloud [control panel](../software/control-panel.md) with a DNS feature.

For a more robust DNS service, up to four DNS servers can be combined in DNS server group. Each server must have its own public IP address. When creating the sales product, the DNS server group must be selected.

More DNS server instances can be combined by using a [floating IP](../networking/ip-addresses.md) or [load balancer](load-balancer.md). This way, multiple servers are behind a single IP.
