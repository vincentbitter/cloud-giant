---
title: Mail Relay
description: Outbound e-mail is complicated, but required by many customers.
icon: lucide/mail-send
status: plan
---

# Mail Relay (SMTP)

Outbound e-mail is one of the most difficult things to do well. Not only it requires customers to setup their DNS correctly, the sender reputation of the server's IP is key. A few bad actors can get you blacklisted quickly, making the service useless and result into complaints fast.

Large e-mail providers maintain a sender reputation for each IP addres. If they receive complaints of their users, or see a huge of e-mail incoming from an IP address that didn't do so before, they will decrease its reputation and block incoming e-mails. Therefore, it's important to warm the IP by first sending small batches of e-mails.

Apart from e-mail providers tracking the IP reputation, there are also public blacklists. If IPs are reported there, or IPs sent e-mail to honeypots, the IP will be listed for a certain time. E-mail providers adjust the IP reputation if an IP is listed on such a blacklist. This can be minor or major, depending on the reputation of the blacklist.

IP warming, strong customer selection, abuse handling, and spam filters can help reduce the risk of being flagged. If an IP is blacklisted, you can pay the fine to get removed, or rotate IPs and start over again building a better sender reputation. Some customers are willing to pay extra for a dedicated IP.

When offering inbound mail services, people expect outbound mail to be included. A typical mailbox user sends 10 to 50 e-mails a month. The e-mails can be sent from same server hosting the mailbox, or a centralized Mail Relay. Centralizing SMTP as a standalone service makes it easier to manage the sender reputation, but also impacts many users if it fails.

Pricing of outbound e-mail can be based on a maximum number of e-mail per month or a fee per sent e-mail. For mailbox users and regular webhosting packages, a lower fixed limit is fine. They don't like to pay per e-mail. Cloud customers like to be more flexible and select larger or pay-as-you-go deals.
