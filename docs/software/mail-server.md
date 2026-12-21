---
title: Mail Server
description: Receive, store, and provide access to customer email.
icon: lucide/inbox
status: plan
---

# Mail Server

Mail server software receives messages for customer domains, stores them in mailboxes, and makes them available to users. A [mailbox service](../services/mailbox.md) combines this software with storage, filtering, customer management, and support.

Users typically access their messages with an email application over IMAP, which keeps folders and message state synchronized across devices. POP3 may also be offered for clients that download messages. Webmail gives customers browser-based access and is commonly exposed through a [control panel](control-panel.md).

Incoming mail delivery depends on each domain's MX records pointing to the service's mail servers in the [DNS](dns-server.md). Outbound sending is a related but distinct capability and can be provided by an authenticated [SMTP server](smtp-server.md).
