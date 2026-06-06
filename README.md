# 📊 Get Set for Data Analytics & Modeling

Welcome, Data Explorer! 🚀 Whether you're just beginning or brushing up on skills, this guide will walk you through everything you need — from installing tools to troubleshooting hiccups — all in one friendly place.

---

## 🧰 Your Dev Toolkit at a Glance

🟦 **Git**  
_Clone code, version your work._

🟪 **PostgreSQL**  
_Reliable, powerful open-source database engine._

⬛ **PSQL (CLI)**  
_Talk directly to your database via terminal._

🐳 **Docker + Compose**  
_Spin up Postgres instantly, no manual setup._

🧑‍💻 **PGAdmin / DBeaver / VS Code**  
_Graphical tools for exploring and querying your data._

---

## 📝 Your Setup in 3 Steps

### Step 1️⃣: Download the Code

Clone the course files onto your machine:

1. Clone the repo:

```bash
git clone https://github.com/Ekediee/postgres-contosoretaildw-db.git
```
2. Download the contoso database file: [Contoso Dataset](https://drive.google.com/file/d/1DNfQ2h_HtgzdTPeWacyvtU448MenIe8R/view?usp=sharing)
3. Copy the downloaded file into the `/data` folder in this repo
> 🔐 Need SSH set up first? Use [GitHub’s SSH guide](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)

---

### Step 2️⃣: Start PostgreSQL

#### 🐳 Option A: Docker (Simplest & Preferred)

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop)  


```bash
cp example.env .env
```

> The `.env` file stores credentials used by PostgreSQL and PGAdmin

3. Start PostgreSQL & PGAdmin in containers:

```bash
# Mac users:
make up

# Windows (or general):
docker compose up -d
```
---
Wait for about 5 minutes for the database to be populated with the `Contoso` data tables.

4. Check containers are running:

```bash
docker ps
```
Identify the container ID's and names

5. Check the data restoration status

```
docker logs --tail 6 <container_name_or_id>
```
If you see a message like: 2026-06-05 11:07:21.040 UTC [1] LOG:  database system is ready to accept connections

You can start querying your database.

6. When you're done with work:

```bash
docker compose stop
```

### Check if data tables are loaded

1. Open a bash terminal inside your container:

```bash
docker exec -it my-postgres-container bash
```

2. Check if tables are loaded:

```bash
psql -U postgres -d postgres -c '\dt'
```

This shows all the tables in the current schema.

---

### Step 3️⃣: Connect to PostgreSQL

Choose any GUI tool you like. Here’s how:

#### 💻 If using a desktop client (like PGAdmin4, DataGrip, DBeaver, or VS Code)

Use the following values to set up a new PostgreSQL connection:
   - **Host**: `localhost`  
   - **Port**: `5432`  
   - **Database**: `postgres`  
   - **Username**: `postgres`  
   - **Password**: `root`  
   - ✅ Save Password  

✅ Test & Save your connection and you’re good to go.

If you are using PGAdmin, remember to define a server name.

### Install PGAdmin 4
1. Go to [PGAdmin 4 Page](https://www.pgadmin.org/download/pgadmin-4-windows/)
2. Click on a version of choice
3. Click on the executable file to download
4. Go to the download directory on your PC and double-click the downloaded `exe` file to start installation

---

## 🧩 Tables Not Loading? Let’s Fix It!

If you don’t see any tables after restoring the database, try these steps depending on how you installed Postgres:

### 🐳 For Docker Users

1. Get your running containers:

```bash
docker ps
```

2. Copy the name of your Postgres container (e.g., `my-postgres-container`)

3. Open a bash terminal inside it:

```bash
docker exec -it my-postgres-container bash
```

4. Run the restore manually from inside the container:

```bash
psql -U $POSTGRES_USER -d $POSTGRES_DB -f /docker-entrypoint-initdb.d/contosoretaildw.sql
```

> ✅ Replace `$POSTGRES_USER` and `$POSTGRES_DB` with actual values from your `.env` file if needed.

5. Optionally check if tables are loaded:

```bash
psql -U postgres -d postgres -c '\dt'
```

This shows all the tables in the current schema.

---

## ❓ Common Errors & Fixes

### ❌ “Connection refused” or can’t connect to localhost?

- Double check host is correct (`localhost` or `my-postgres-container`)
- Ensure Docker is running and the container is up
- Try restarting the services

---

### 🔄 Port 5432 already in use?

You may have another service (like another DB) using it.

#### macOS:

```bash
lsof -i :5432
kill -9 <PID>
```

#### Windows:

```cmd
netstat -ano | findstr :5432
taskkill /PID <PID> /F
```

---

### 🕵️ Not sure which container is which?

Run:

```bash
docker ps
```

Look under the `NAMES` column for `my-postgres-container` and `pgadmin`.

---

### 🔁 Want a fresh start?

Stop and remove all running containers:

```bash
docker compose down
docker compose up -d
```

Or use:

```bash
make restart
```

---

## 🔧 Helpful Docker Make Commands

| Command           | What it does                    |
|------------------|----------------------------------|
| `make up`        | Start Postgres and PGAdmin       |
| `make stop`      | Stop both containers             |
| `make restart`   | Restart the Postgres container   |
| `make logs`      | View logs from containers        |
| `make inspect`   | Inspect container configuration  |
| `make ip`        | Get container IP address         |

---

🎉 That’s it! You’re all set for the next chapters of your data journey.
