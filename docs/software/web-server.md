---
title: Web Server
description: Serve customer websites over HTTP and HTTPS.
icon: lucide/globe
status: plan
---

# Web Server

Web server software accepts HTTP and HTTPS requests and serves website files or passes requests to an application. It is the core server software for [webhosting](../services/webhosting.md) and also supports customer websites running on VPS or dedicated servers.

## Shared and Dedicated Hosting

In shared hosting, one web server hosts many customer accounts. Each account should be isolated and limited to its assigned storage, process, and bandwidth allowances. The provider configures virtual hosts, TLS certificates, and application settings while the customer manages the content through a [control panel](control-panel.md).

On a dedicated server or VPS, the customer may manage more of the web server configuration themselves. Managed hosting can still provide a standard environment and preconfigured control panel, while unmanaged hosting gives the customer direct responsibility for application and server settings. Providers can use this themselves to host their own websites or applications as well.

## Software Choices

Commercial and open-source web servers are available. The choice affects configuration, supported application runtimes, resource use, and the customer's familiarity with the environment. Application support and control panel integration can be more important than minor differences in raw performance.

The provider should keep certificates and server software up to date, isolate customer accounts, limit resource use, and monitor availability and response times. Add [DNS](../services/dns.md) separately when domains and records are managed by the hosting provider. FTP or web-based file management is also commonly supplied through the hosting control panel.
