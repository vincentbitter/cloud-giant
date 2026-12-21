---
title: Spam Filter
description: Filter unwanted or harmful email for mailbox and relay services.
icon: lucide/shield-check
status: plan
---

# Spam Filter

Spam filter software analyzes email and identifies unwanted or harmful messages. It is an important part of a [mailbox service](../services/mailbox.md): weak filtering leaves customers with unwanted mail, while overly aggressive filtering can hide legitimate messages.

Filters can be applied to incoming mail before it reaches a customer's mailbox. Give customers a way to review quarantined messages or report false positives when the service supports it. Filtering rules and detection data need ongoing maintenance, and processing messages consumes server resources.

Filtering and abuse controls can also help protect an [SMTP relay](../services/mail-relay.md) from suspicious traffic. A filter is only one part of that protection; authenticate customer access, enforce quotas, and monitor sending behavior to limit the impact of compromised accounts or abusive customers.
