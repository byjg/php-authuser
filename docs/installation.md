---
sidebar_position: 2
title: Installation
---

# Installation

## Requirements

- PHP 8.3 to 8.6
- Composer

## Install via Composer

Install the library using Composer:

```bash
composer require byjg/authuser
```

## Create the Tables

The library stores users in two tables, `users` and `users_property`. For MySQL / MariaDB, run
`db/install-mysql.sql` (in `vendor/byjg/authuser/` after the install). The other databases are in
[Database Storage](database-storage.md#default-schema).

## Running Tests

```bash
composer test
```

## Next Steps

- [Getting Started](getting-started.md) - Learn the basics
- [Database Storage](database-storage.md) - Set up database storage
