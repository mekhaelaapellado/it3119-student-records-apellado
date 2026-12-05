# Setup Guide

## Student Records System

### 1. Requirements
- Visual Studio Code
- Node.js and npm
- Supabase account
- GitHub account
- Vercel account

### 2. Create a Supabase Project
1. Sign in to Supabase.
2. Create a new project.
3. Open the SQL Editor.

### 3. Prepare the Database
Run the SQL files in this order:

1. `database/schema.sql`
2. `database/seed.sql`
3. `database/views.sql`
4. `database/functions.sql`
5. `database/triggers.sql`

Run `database/queries.sql` for reports and testing.

### 4. Configure Authentication and Security
1. Create the required authentication users.
2. Copy the authorized user IDs from Supabase Authentication.
3. Update the UID allowlist in `database/rls-policies.sql`.
4. Run the RLS policies script in the SQL Editor.
5. Confirm that only approved operators can access records.

### 5. Configure Environment Variables
1. Open the project folder in VS Code.
2. Create `.env.local` using `.env.example` as a guide.
3. Add the Supabase project URL and publishable key.
4. Never share secret keys or passwords.

### 6. Run the Application Locally
Open the VS Code terminal at the project root and run:

```bash
npm install
npm run dev
```

Open the local URL displayed in the terminal.

### 7. Build the Application
Run:

```bash
npm run build
```

Check that the build completes successfully.

### 8. Deploy the Application
1. Push the project source files to GitHub.
2. Import the GitHub repository into Vercel.
3. Configure the required environment variables in Vercel.
4. Deploy the application.
5. Open the production URL and test the system.

### 9. Project Links

**GitHub Repository:**  
https://github.com/mekhaelaapellado/it3119-student-records-apellado

**Live Website:**  
https://it3119-student-records-apellado.vercel.app/

**Reminder:** Use synthetic student records and protect all credentials.