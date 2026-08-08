# n8n Local Setup

This guide sets up the exact local environment used by this project:

- n8n
- PostgreSQL 17
- pgAdmin 9.16
- Docker Compose

The setup was built on Windows 11 with Docker Desktop.

## 1. Install Docker Desktop

Install and open Docker Desktop.

Then open **PowerShell** and check:

```powershell
docker --version
docker compose version
```

Both commands should return a version.

---

## 2. Clone the repository

Recommended location:

```text
C:\n8n
```

In PowerShell:

```powershell
cd C:\
git clone <REPOSITORY_URL> n8n
cd C:\n8n
```

You should now be inside:

```text
C:\n8n
```

You should see:

```text
docker-compose.yml
README.md
.env.example
```

---

## 3. Create the `.env` file

The `.env` file contains the passwords and configuration used by Docker Compose.

From:

```text
C:\n8n
```

run:

```powershell
Copy-Item .env.example .env
```

Open it:

```powershell
notepad .env
```

Set these values:

```env
POSTGRES_USER=your_postgres_user
POSTGRES_PASSWORD=your_postgres_password
POSTGRES_DB=n8n

TZ=your_timezone

N8N_ENCRYPTION_KEY=your_encryption_key

N8N_HOST=localhost
N8N_PORT=5678
N8N_PROTOCOL=http

PGADMIN_DEFAULT_EMAIL=your_email
PGADMIN_DEFAULT_PASSWORD=your_pgadmin_password
```

### Important

Keep the real `.env` private.

Do not commit it to Git.

**Do not change `N8N_ENCRYPTION_KEY` after n8n has stored credentials.**

---

## 4. Check the Docker Compose file

The project uses these versions:

```text
n8n        2.31.7
PostgreSQL 17
pgAdmin    9.16
```

The three Docker services are:

```text
n8n
n8n-postgres
n8n-pgadmin
```

PostgreSQL is used as n8n's database.

The project stores data locally:

```text
C:\n8n\n8n_data
C:\n8n\postgres_data
C:\n8n\pgadmin_data
```

Do not delete these folders unless you intentionally want to reset the environment.

---

## 5. Start the project

Make sure Docker Desktop is running.

In PowerShell:

```powershell
cd C:\n8n
```

Pull the images:

```powershell
docker compose pull
```

Then start everything:

```powershell
docker compose up -d
```

You should see the three containers start.

---

## 6. Check that everything is running

Run:

```powershell
docker compose ps
```

You should see:

```text
n8n
n8n-pgadmin
n8n-postgres
```

PostgreSQL should show:

```text
healthy
```

n8n and pgAdmin should show:

```text
Up
```

---

## 7. Open n8n

Open your browser:

```text
http://localhost:5678
```

If this is a fresh database, n8n will ask you to create the owner account.

If the database already contains an account, log in normally.

---

## 8. Open pgAdmin

Open:

```text
http://localhost:8080
```

Log in using:

```text
PGADMIN_DEFAULT_EMAIL
PGADMIN_DEFAULT_PASSWORD
```

from your `.env`.

---

## 9. Connect pgAdmin to PostgreSQL

Inside pgAdmin:

1. Create a new server.
2. Name it:

```text
n8n
```

3. Use these connection settings:

```text
Host: postgres
Port: 5432
Database: value of POSTGRES_DB
Username: value of POSTGRES_USER
Password: value of POSTGRES_PASSWORD
```

**Important:** use `postgres` as the host, not `localhost`.

The PostgreSQL container is called `postgres` inside the Docker network.

If the connection works, pgAdmin can access the n8n database.

---

## 10. Verify n8n is using PostgreSQL

Create and save a test workflow in n8n.

Then in pgAdmin, open the n8n database and find:

```text
workflow_entity
```

After saving the workflow, you should see a row there.

This confirms that n8n is storing workflows in PostgreSQL.

---

# Daily use

## Start everything

```powershell
cd C:\n8n
docker compose up -d
```

Then open:

```text
http://localhost:5678
```

## Stop everything

```powershell
cd C:\n8n
docker compose down
```

Your data remains because it is stored in the local data folders.

## Restart everything

```powershell
cd C:\n8n
docker compose restart
```

## Check status

```powershell
docker compose ps
```

## View n8n logs

```powershell
docker compose logs -f n8n
```

Press `Ctrl + C` to stop viewing the logs.

## View PostgreSQL logs

```powershell
docker compose logs -f postgres
```

## View pgAdmin logs

```powershell
docker compose logs -f pgadmin
```

---

# If something doesn't work

## n8n doesn't open

Run:

```powershell
docker compose ps
```

Then:

```powershell
docker compose logs n8n
```

---

## PostgreSQL is not healthy

Run:

```powershell
docker compose logs postgres
```

Do **not** delete `postgres_data` immediately.

---

## n8n cannot connect to PostgreSQL

Check that:

```text
POSTGRES_USER
POSTGRES_PASSWORD
POSTGRES_DB
```

in `.env` are correct.

Also remember:

```text
DB host = postgres
DB port = 5432
```

Do not use `localhost` for the database host from inside n8n.

---

## n8n asks for the owner account again

This normally means n8n is using a fresh PostgreSQL database.

Check whether:

```text
postgres_data
```

was deleted.

Deleting that folder removes the existing n8n database.

---

# Reset everything

Only do this if you want a completely fresh environment.

**This deletes your local n8n database, workflows, users, credentials, and execution history.**

First stop the project:

```powershell
cd C:\n8n
docker compose down
```

Then delete the data:

```powershell
Remove-Item -Recurse -Force .\postgres_data
Remove-Item -Recurse -Force .\n8n_data
Remove-Item -Recurse -Force .\pgadmin_data
```

Start again:

```powershell
docker compose up -d
```

Then open:

```text
http://localhost:5678
```

n8n should behave like a fresh installation.

---

# Important project decisions

### PostgreSQL 17

The project uses PostgreSQL 17.

PostgreSQL 18 caused data-directory/startup problems during the original setup, so PostgreSQL 17 was kept for this lab.

### Pinned versions

The Docker images are intentionally pinned:

```text
n8n: 2.31.7
postgres: 17
pgadmin: 9.16
```

This keeps the environment reproducible.

### No PostgreSQL installation on Windows

PostgreSQL runs inside Docker.

### No pgAdmin installation on Windows

pgAdmin also runs inside Docker.

### n8n database

n8n uses PostgreSQL, not SQLite.

### Encryption key

Keep the same:

```text
N8N_ENCRYPTION_KEY
```

for an existing database.

---

# Quick reference

| Service                | Address               |
| ---------------------- | --------------------- |
| n8n                    | http://localhost:5678 |
| pgAdmin                | http://localhost:8080 |
| PostgreSQL from Docker | `postgres:5432`       |

Main commands:

```powershell
cd C:\n8n

docker compose up -d
docker compose down
docker compose restart
docker compose ps
docker compose logs -f n8n
```

That's all you need to get the project running and start learning n8n.
