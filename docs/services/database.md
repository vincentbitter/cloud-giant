---
title: Database
description: Offer databases in webhosting packages or as standalone and cloud services.
icon: lucide/database
status: plan
---

# Database

A database stores structured data for websites and applications. Almost every dynamic web application uses one, and cloud applications may use several for different workloads. Customers can provision individual databases with webhosting, buy a standalone database service, or use managed databases as part of a cloud platform.

## Where Databases Are Offered

**Webhosting**: Databases are commonly included as part of a hosting package.

**Standalone database**: A customer may need database capacity without buying webhosting or a full cloud platform. This option suits applications hosted elsewhere and gives the database its own product, pricing, storage, and availability.

**Cloud platform**: Databases are a popular managed cloud service because applications need reliable storage that can scale independently from the servers running application code. Customers may choose a database type or tier based on performance, storage, and availability needs.

## Availability

Database availability is important because an application can lose all of its stored state if the database becomes unavailable or inaccessible. High availability can be achieved with replication, backups, and redundant infrastructure. Customers expect very high uptime and reliability for their databases if sold as a managed service.

## Resources

Database workloads can change quickly. Imports, reports, application deployments, and traffic increases can cause short spikes in CPU, memory, storage, network, or connection usage.

Offer packages with clear resource and storage limits, and monitor usage closely. A provider may scale or add servers, before performance issues impact customers.

## Security

A database often contains personal or business-critical information, so appropriate security measures are essential. A good firewall can help restricting connections to trusted sources.

## Strategic Recommendations

**New provider, limited budget**: Focus on webhosting first. This also includes databases to learn and experiment with. When growing, consider separating database workloads onto dedicated servers to improve performance and reliability.

**Growing provider**: Specialize in database offerings by providing dedicated infrastructure with high availability. Don't expect huge customer numbers, but the revenue per customer can be significant due to the specialized service and reliability guarantees. Also, this can be a start to build a cloud platform.

**Cloud provider**: Offer managed databases as part of the cloud platform, with high scaling and availability. Databases are important in a cloud offering, but require significant investment in infrastructure, monitoring, and security to meet customer expectations.

## How to setup

Start with one or more VPS or dedicated servers and install [database server software](../software/database-server.md). For webhosting, the database server can run with the web server or on separate infrastructure. For standalone or cloud databases, deploy dedicated database infrastructure and provision customers through the sales product.

Use a [control panel](../software/control-panel.md) or cloud console for database creation and management, and use the [client portal](../software/client-portal.md) for ordering and billing. Configure storage, backups, resource limits, and network access before offering the database to customers.
