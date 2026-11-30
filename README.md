# Harvest Power – COS10026 Applied Web Project Part 2

Group 03 – Phan Quang Huy (106219394), Trần Tấn Nghĩa (106394660), Lê Phạm Hoàng Hải (105997220).

The Part 1 static website rebuilt with PHP and MySQL. It runs on XAMPP (PHP cannot run on GitHub Pages).

## Setup
1. XAMPP Control Panel: start **Apache** and **MySQL**.
2. Put this folder at `C:\xampp\htdocs\project2` (the folder name must be exactly `project2`).
3. Open http://localhost/phpmyadmin → **Import** → choose `harvest_power.sql` → **Go**.
   This creates the `harvest_power` database with the tables `jobs`, `eoi`, `users` and `about`.
4. Open http://localhost/project2/index.php

Manager login: http://localhost/project2/login.php – username **admin**, password **admin**
(stored in the `users` table as a `password_hash()` value, never as plain text).

## Features
| Brief requirement | Files |
|---|---|
| Shared header, menu and footer | `header.inc`, `nav.inc`, `footer.inc` |
| Database settings (user `root`, no password) | `settings.php` |
| EOI table with status New / Current / Final | `harvest_power.sql`, `process_eoi.php` |
| Server-side validation of the application form, EOI number confirmation, no direct access | `apply.php`, `process_eoi.php` |
| Jobs loaded from the database, job search | `jobs.php` |
| Manager login with hashed passwords, logout | `login.php`, `logout.php` |
| Manager queries: list all, by job reference, by first/last name, delete by job reference, change status, sort | `manage.php` |
| About page loaded from the database (contributions, quotes, fun facts, group photo) | `about.php`, `harvest_power.sql` |

## Contributions (Part 2)
| Member | Work |
|---|---|
| Phan Quang Huy | Project structure (include files, `settings.php`, `harvest_power.sql`); `process_eoi.php`; `manage.php`; `about.php` loaded from the database; footer layout fix; bug fixes in `jobs.php` and `login.php` (23 Nov); GitHub, Jira and Discord coordination |
| Trần Tấn Nghĩa | `jobs.php` loaded from the database and the job search bar |
| Lê Phạm Hoàng Hải | `login.php` with `password_verify()` and sessions |

The full history of who changed what is in the GitHub commit log and on the Jira board.

## Security
- Prepared statements for every query that uses user input (SQL injection).
- `htmlspecialchars()` on every value printed to the page (cross-site scripting).
- All form input is checked on the server; the application form has HTML validation turned off on purpose.
- `manage.php` redirects to `login.php` without a session; the sort column is limited to a fixed list.
- `process_eoi.php` cannot be opened directly – it redirects to `apply.php`.

## Acknowledgement of Generative AI use
Huy: Claude (Anthropic) was used to help build the starter structure (include files, database script, page conversion), to write and explain `process_eoi.php`, `manage.php` and the database version of `about.php`, to write step-by-step guides for the team, and to find and fix bugs. The team reviewed and tested all code and can explain the parts each member worked on.

Nghia: ChatGPT (OpenAI) provided guidance on connecting jobs.php to the database and implementing the search bar filter, as well as identifying and resolving syntax or query errors. Every piece of code was thoroughly tested and checked before being added to the project.
