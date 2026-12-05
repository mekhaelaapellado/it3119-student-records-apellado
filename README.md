# Student Records System

**Author:** Mekhaela Apellado

A simple class system for managing fictional student records.

## Features

- Approved operator sign in
- Student CRUD (Add, View, Edit, Delete)
- Search student records
- Course and department labels
- Student counts by course
- Automatic update timestamp

Departments and courses are maintained in Supabase Table Editor.

## Tools

- VS Code
- Node.js and npm
- HTML/CSS/JavaScript
- Vite
- Supabase
- GitHub
- Vercel

These steps use hosted free options; not all services are open source.

## Links

**Live system:** https://it3119-student-records-apellado.vercel.app/

**Repository:** https://github.com/mekhaelaapellado/it3119-student-records-apellado

## Local Setup

1. Install current Node.js LTS.
2. Download, extract, or clone this repository.
3. Open its root folder in VS Code.
4. Run `npm install`.
5. Copy `.env.example` to `.env.local` and enter your public client settings.
6. Follow `documentation/setup-guide.md` to prepare a fresh database.
7. Run `npm run dev`.
8. Run `npm run build` before deployment.

## Database and Access

Three tables: `department`, `courses`, and `students`. There are two foreign keys.

Apply scripts in the order documented in `documentation/setup-guide.md`.

Users register with email and password, confirm their email, and require instructor approval for records access through the RLS UID allowlist.

Only approved operators can access shared records.

Do not publish credentials. Use synthetic student records only.

## Limitations

- Registration requires email confirmation and instructor approval for records access.
- There is no separate admin role or per-user record ownership.
- There is no course or department CRUD in the website.