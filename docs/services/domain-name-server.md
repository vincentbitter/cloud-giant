---
title: DNS
description: DNS is one of the most essential parts of the internet.
icon: lucide/milestone
status: plan
---

# Domain Name Server (DNS)

A fundamental service for many others is a Domain Name Server (DNS). Without DNS, websites cannot be reached by their domain name, e-mail cannot be delivered, and servers are not able to find each others by their hostname. Although DNS can be offered as a stand-alone service, customers are not very likely to pay for it. Most domain registrars offer DNS for free, so it is not a very interesting product, unless the company has a very good reputation.

When buying webhosting, customers expect a basic DNS service to be included. This can be hosted on the same server as the webhosting itself, or as a separate service. It doesn't add a lot of value to have high-available DNS though, if the webhosting account is not. When having many webhosting servers, for maintenance and cost optimization, it can however be efficient to have it centralized anyway.

Within cloud platforms, customers might need a public DNS for their services to be reachable via a URL. Also, a private DNS can be used to wire services within the cloud platform.

DNS requires low resources to host, but is not a money maker. Customers won't buy certain products without it, so you are obligated in that sense to offer it for a low price, or as part of another service. Don't underestimate the importance of a solid DNS service though! It is one of the most essential components to make webservices and e-mail available. If it's down, all services depending on it, become unavailable too! Georedundancy, loadbalancers and floating IPs can help improving the uptime.

- Zones
  - Domain
  - Records
    - Hostname
    - IP
