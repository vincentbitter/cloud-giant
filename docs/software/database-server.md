---
title: Database Server
description: Store and manage structured customer data.
icon: lucide/database
status: plan
---

# Database Server

Database server software stores structured data for applications and websites. It creates databases and accounts, accepts authenticated connections, and provides the storage and compute resources required by customer workloads. Database server software supports the [database service](../services/database.md) and is commonly included with [webhosting](../services/webhosting.md).

## Deployment Options

Database servers can run on the same server as a website or on separate infrastructure. Keeping them together is simpler and reduces infrastructure costs for small deployments. Separating them allows database storage and resources to be managed independently and reduces the effect of a busy database or web server on the other service.

When offering databases to many customers, the provider can run one database server for all customer databases, isolate larger or higher-priority customers on separate servers, or deploy database server clusters for replication and high availability. Database server software requires enough memory and storage for the databases it hosts.

Plans should specify database storage, and resource limits where customers share a server.

## Management

A [control panel](control-panel.md) can create databases and accounts, assign credentials, and expose backup or restore options. The provider is responsible for applying updates and monitoring storage and performance.
