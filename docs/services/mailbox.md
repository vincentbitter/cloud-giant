---
title: Mailbox
description: Receive, store, and manage email for your customers' domains.
icon: lucide/inbox
status: plan
---

# Mailbox

A mailbox lets a customer receive and store email at an address on their own domain. Users access messages through the webmail interface in the [control panel](../software/control-panel.md), or an email application using IMAP or POP3. Receiving mail and sending mail are related but distinct services: mailbox customers usually expect to send replies too, often through a [mail relay](mail-relay.md).

Mailbox service is a familiar part of many webhosting packages. Customers expect it to be easy to set up and reasonably priced, rather than a premium product. Standalone mailbox hosting can also suit individuals and small organizations that want a more premium email experience on their own domain.

## Service Components

| Component                                         | Purpose                                                                                                                     |
| ------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| **Mailbox**                                       | Give users individual inboxes to receive and store their emails and access it via IMAP or POP3.                             |
| **Spam and malware filtering**                    | Reduce unwanted or harmful messages before they reach the inbox.                                                            |
| **[Control panel](../software/control-panel.md)** | Let customers setup and manage their mailboxes, and access and organize their messages in a browser via a webmail.          |
| **[DNS](domain-name-server.md)**                  | Direct incoming mail to the service using MX records; related authentication records help recipients assess outgoing email. |
| **[Mail relay](mail-relay.md)**                   | Allow users to send messages, subject to its limits and policies.                                                           |

## Hosting and Reliability

Email contains personal and business information, so customers care about confidentiality, access control, and dependable data handling. Losing messages or making mailboxes unavailable can disrupt their work. Plan for backups and recovery, monitor storage and service health, and make sure security is in place.

Incoming mail depends on correct [DNS](domain-name-server.md) records and reachable mail servers. Spam filtering is also central to the customer experience: weak filtering lets unwanted mail through, while overly aggressive filtering can hide legitimate messages. Provide a way to review quarantined mail or report filtering problems where appropriate.

Running mailbox infrastructure requires ongoing maintenance, storage, filtering capacity, and operational support. Using an external mail platform can reduce that burden, but affects costs.

## Strategic Recommendations

**Webhosting provider**: Offer a practical mailbox option if customers expect email with their hosting package. Set clear storage and sending limits, and consider an external spam-filtering service if maintaining your own is not worthwhile.

**Standalone provider**: Compete on reliable service, effective spam filtering, and security. Make sure backups are in place, and invest heavily on security and spam filters. Only then, customers will trust you with one of their most important services.

**Cloud provider**: Evaluate mailbox hosting against customer demand. On cloud platforms inbound email is not that important for customers, but they do rely on outbound email services for their automated notifications and messages.
