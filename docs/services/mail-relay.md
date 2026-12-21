---
title: Mail Relay
description: Send customer email through a managed outbound mail service.
icon: lucide/mail-send
status: plan
---

# Mail Relay

A mail relay sends email on behalf of customers' websites, applications, and mailboxes. It accepts messages from an authorized customer or service and delivers them to the recipients' mail providers. Customers expect outbound email to be included with a [mailbox](mailbox.md), while applications and cloud services often need a separate way to send notifications.

Sending email reliably is harder than simply accepting a message. Recipient providers use a range of signals to decide whether to accept, reject, or filter mail. These include the sending IP and domain's reputation, authentication, recipient complaints, and sending patterns. Poor practices by one customer can affect delivery for other customers who share the service.

## Deliverability and Abuse

Good reputation takes time to establish and can be damaged by spam complaints, invalid recipients, compromised accounts, or sudden changes in sending volume. Increase sending gradually when introducing a new IP or domain, and investigate delivery problems rather than repeatedly changing infrastructure. Public blocklists are one signal among many; removal from a list does not guarantee that messages will reach inboxes.

Some customers might demand a dedicated IP on the mail relay service. It's important the IP you hand them has a good reputation by first sending enough consistent, legitimate traffic.

Protect the service with strong customer selection, sensible quotas, and abuse monitoring. Preventing and containing abuse protects deliverability for other customers.

## Operations and Reliability

Centralizing outbound email makes it easier to maintain authentication, monitor delivery, and handle abuse than running an independent mail server for every product. It also creates a shared dependency: if the relay is unavailable or its reputation is damaged, many customers may be affected. Monitor delivery and queue health, and retain enough capacity for normal peaks.

## Strategic Recommendations

**New provider, limited budget**: Include a modest sending allowance with mailboxes and webhosting. Use an established external relay if operating your own service would be too costly or difficult to maintain.

**Growing provider**: Centralize sending where it improves visibility and abuse handling. Invest in spamfilters and offer dedicated IPs to those wo require it.

**Cloud provider**: Offer mail relay as a separate service with flexible pay-as-you-go quotas. Design for abuse prevention and delivery monitoring from the start; raw sending volume alone is not a useful measure of service quality.

## How to setup

Start with a VPS or dedicated server running an [operating system](../software/operating-system.md), then install [SMTP server software](../software/smtp-server.md). Add a [spam filter](../software/spam-filter.md) or equivalent abuse controls to protect the service and its shared sending reputation.

Give the server at least one public IP address, or put it behind a [load balancer](load-balancer.md) with one.

Use the [client portal](../software/client-portal.md) for ordering and billing, and a [webhosting control panel](../software/control-panel.md) or cloud console to provision customer credentials, quotas, and sending options.
