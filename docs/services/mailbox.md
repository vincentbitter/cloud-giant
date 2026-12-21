---
title: Mailbox
description: Receive, store, and manage email for your customers' domains.
icon: lucide/inbox
status: plan
---

# Mailbox

A mailbox lets a customer receive and store email at an address on their own domain. Receiving mail and sending mail are related but distinct services: mailbox customers usually expect to send replies too, often through a [mail relay](mail-relay.md).

Mailbox service is a familiar part of many webhosting packages. Customers expect it to be easy to set up and reasonably priced, rather than a premium product. Standalone mailbox hosting can also suit individuals and small organizations that want a more premium email experience on their own domain.

## Customer Experience

Customers need a simple way to create and manage mailboxes, access messages, and recover from common problems. A [control panel](../software/control-panel.md) can provide mailbox management and webmail, while a [mail server](../software/mail-server.md) provides mailbox storage and access through email applications. Incoming messages depend on the domain's MX records pointing to the service.

Spam and malware filtering are important parts of the offering. Filters should reduce unwanted messages without hiding legitimate mail; customers benefit from a way to review quarantined messages or report filtering problems. These filtering tools are described in [spam filter software](../software/spam-filter.md).

## Hosting and Reliability

Email contains personal and business information, so customers care about confidentiality, access control, and dependable data handling. Losing messages or making mailboxes unavailable can disrupt their work. Plan for backups and recovery, monitor storage and service health, and make sure security is in place.

Incoming mail depends on correct [DNS](dns.md) records and reachable mail servers. Spam filtering is also central to the customer experience: weak filtering lets unwanted mail through, while overly aggressive filtering can hide legitimate messages. Provide a way to review quarantined mail or report filtering problems where appropriate.

Running mailbox infrastructure requires ongoing maintenance, storage, filtering capacity, and operational support. Using an external mail platform can reduce that burden, but affects costs.

## Strategic Recommendations

**Webhosting provider**: Offer a practical mailbox option if customers expect email with their hosting package. Set clear storage and sending limits, and consider an external spam-filtering service if maintaining your own is not worthwhile.

**Standalone provider**: Compete on reliable service, effective spam filtering, and security. Make sure backups are in place, and invest heavily on security and spam filters. Only then, customers will trust you with one of their most important services.

**Cloud provider**: Evaluate mailbox hosting against customer demand. On cloud platforms inbound email is not that important for customers, but they do rely on outbound email services for their automated notifications and messages.

## How to setup

Start with a VPS or dedicated server running an [operating system](../software/operating-system.md), and install [mail server software](../software/mail-server.md) to receive and store messages. Add [spam filtering software](../software/spam-filter.md) to reduce spam and malware, and plan for sufficient storage, backups, and recovery. The spam filter can run on a separate server, or rented as a service.

Configure customer domains to point their MX records to the mail service using your [DNS service](dns.md) or the customer's DNS provider. Provide a [control panel](../software/control-panel.md) for mailbox management and webmail, and use the [client portal](../software/client-portal.md) for orders and billing. If customers will send mail too, include a [mail relay](mail-relay.md) in the sales product as well.
