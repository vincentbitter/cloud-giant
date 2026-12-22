---
title: Webhosting
description: Host websites and offer the related services customers expect in a webhosting package.
icon: lucide/layout
status: plan
---

# Webhosting

Webhosting gives customers space and resources to publish websites without managing an entire server themselves. A typical package includes a website, domain and DNS configuration, databases, and often email. Customers expect these parts to work together and be manageable from one place.

## Ways to Offer Webhosting

**Reseller hosting** lets a new provider sell hosting accounts on another provider's infrastructure. It is a quick way to start with less equipment and operational responsibility, but limits control over the platform, pricing, and support experience.

**Self-managed hosting** gives the provider control over servers, packages, and customer experience. It also means managing capacity, software updates, security, backups, and availability. Shared hosting places multiple customer accounts on the same server, making efficient use of resources but requiring fair limits and isolation between accounts.

## What Customers Expect

Customers need an easy way to connect their domain, publish and update website files, and configure common website components. A webhosting [control panel](../software/control-panel.md) can provide file and FTP management, databases, DNS, email accounts, webmail, backups, and resource usage. Application installers and statistics can be useful additions.

Not every package needs every feature. Email and databases may be included, sold as add-ons, or provided by another service. Make package limits clear, including storage, traffic, databases, and mailboxes

## Operations and Reliability

Hosting many customer websites on shared servers can make resource use economical, but a busy or compromised account can affect other customers. Monitor server capacity and service health, and keep software patched. Backups help recover from mistakes or failures, but should be stored separately from the systems they protect.

Availability expectations depend on the package and the services it includes. A website may rely on its web server, database, DNS, and sometimes email. Improving the availability of one component does not remove failures in the others, so build the service around the level of reliability customers are paying for.

## Strategic Recommendations

**New provider, limited budget**: Start with a reseller package to learn what customers need and avoid investing in servers before demand is established.

**Growing provider**: Consider self-managed servers when customer volume and revenue justify the cost of infrastructure and operations. Standardized packages and automation help keep account setup and support manageable. A VPS can be a nice step up and is usually cheaper and more reliable than a single dedicated server. However, a dedicated server offers way more resources.

**Large provider**: Spread your services over multiple dedicated servers to increase reliability, while reducing costs on maintenance.

## How to setup

To offer self-managed webhosting, provide a [dedicated server](dedicated-server.md) or [VPS](virtual-private-server.md) running an [operating system](../software/operating-system.md) and install the following software:

- [Database server](../software/database-server.md)
- [DNS server](../software/dns-server.md)
- [FTP server](../software/ftp-server.md)
- [Mail server](../software/mail-server.md)
- [SMTP server](../software/smtp-server.md)
- [Spam filter](../software/spam-filter.md)
- [Web server](../software/web-server.md)

Apart from the web and FTP server, the components listed above can also be hosted on a separate system. Database, mail and SMTP server are technically optional, but highly demanded by customers. Selling webhosting packages without those is almost impossible.

Add a webhosting [control panel](../software/control-panel.md) with the features you plan to sell, then use the [client portal](../software/client-portal.md) to let customers order and manage their accounts.

For a reseller package, choose a hosting provider and configure the products you will resell instead of installing and operating the server software yourself.
