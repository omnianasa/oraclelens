# OracleLens 🔍
### An Object-Oriented Oracle Database Terminal Explorer

OracleLens is a Python-based command-line application designed to make exploring Oracle Database easier and more intuitive. It provides an interactive terminal interface for inspecting database metadata, understanding schema structures, and browsing table data without writing repetitive SQL queries for every operation.

Built to work with **Oracle Database 23ai**, OracleLens combines a lightweight Python CLI with a Docker-based database environment, making it easy for developers and students to set up, connect to, and explore an Oracle database.

## ✨ Features

- **Database Connection:** Connect to an Oracle database using environment-based configuration.
- **Schema Exploration:** List and search database tables and views.
- **Column Inspection:** Explore table columns and their data types.
- **Relationship Discovery:** Inspect foreign-key relationships between tables.
- **Index Inspection:** View indexes and their associated columns.
- **Constraint Exploration:** Inspect primary keys, foreign keys, unique constraints, and other table constraints.
- **Data Browsing:** Display table records with pagination.
- **Read-Only SQL Queries:** Execute SELECT statements directly from the terminal.
- **Sequence Management:** Explore sequences and inspect their properties.
- **User & Privilege Inspection:** View database users, account information, roles, and system privileges.
- **Interactive CLI:** Access database exploration commands through a simple terminal interface.

## 🛠️ Technologies

- Python 3.12+
- Oracle Database 23ai
- Docker & Docker Compose
- Oracle SQL / SQL*Plus
- Python Oracle Database Driver

## 🐳 Setting Up Oracle Database 23ai with Docker

OracleLens can be used with an existing Oracle Database instance. If you don't have one, you can create a local Oracle 23ai environment using Docker Compose.

### Prerequisites

- Docker and Docker Compose installed.
- At least 8 GB of available RAM.
- A system capable of running the Oracle Database Docker image.

### 1. Start the Database

Clone the repository or navigate to the directory containing `docker-compose.yml`.

Start the Oracle container:

```bash
docker-compose up -d
```

This downloads the required image if it is not already available and starts the database in detached mode.

### 2. Monitor Database Initialization

Oracle Database may take several minutes to initialize.

Check the container logs:

```bash
docker-compose logs -f
```

Wait until the database reports that it is ready to accept connections.

### 3. Connect to Oracle Database

You can connect using SQL*Plus inside the Docker container:

```bash
docker exec -it oracle-23ai bash
```

Then:

```bash
sqlplus system/SysPassword1@//localhost/FREEPDB1
```

Alternatively, if SQL Command Line or SQL*Plus is installed on your host machine:

**SQL Command Line:**

```bash
sql system/SysPassword1@//localhost/FREEPDB1
```

**SQL*Plus:**

```bash
sqlplus system/SysPassword1@//localhost/FREEPDB1
```

### 4. Database Connection Details

For external database clients, use the following configuration:

| Setting | Value |
|---|---|
| Host | `localhost` |
| Port | `8521` |
| Service Name | `FREEPDB1` |
| Username | `system` |
| Password | `SysPassword1` |

These values assume the Docker Compose configuration maps host port `8521` to the Oracle listener port inside the container.

You can also connect using VS Code with the Oracle SQL Developer extension by creating a connection with the same details.

## 🚀 Installing OracleLens

### Prerequisites

- Python 3.12 or later.
- Access to an Oracle Database instance.
- Valid database credentials.
- Network access to the configured database service.

### 1. Clone the Repository

```bash
git clone https://github.com/omnianasa/oraclelens.git
cd oraclelens
```

### 2. Create a Virtual Environment

```bash
python3 -m venv .venv
```

Activate it:

**Linux / macOS:**

```bash
source .venv/bin/activate
```

**Windows:**

```bash
.venv\Scripts\activate
```

### 3. Install OracleLens

Upgrade pip and install the project:

```bash
python -m pip install --upgrade pip
python -m pip install -e .
```

Editable installation makes the `oraclelens` command available in the active environment when the project entry point is configured correctly.

### 4. Configure the Database Connection

Create your environment configuration file:

```bash
cp .env.example .env
```

On Windows Command Prompt, you can use:

```cmd
copy .env.example .env
```

Update `.env` with your database credentials:

```dotenv
ORACLE_USER=your_username
ORACLE_PASSWORD=your_password
ORACLE_DSN=localhost:8521/FREEPDB1
```

Replace the values with your actual Oracle Database connection details.

**Important:** Never commit your `.env` file or expose your database credentials in public repositories.

### 5. Launch OracleLens

Run the CLI:

```bash
oraclelens
```

Alternatively, launch it as a Python module:

```bash
python -m oraclelens.main
```

If the database connection succeeds, OracleLens opens its interactive command prompt.

## 💻 Command Reference

Once OracleLens is running, use the following commands to explore your database.

| Command | Description |
|---|---|
| `help` | Show available commands |
| `status` | Test the database connection |
| `tables [search]` | List tables, optionally filtered |
| `views [search]` | List views, optionally filtered |
| `describe TABLE` | Show column information |
| `relations TABLE` | Show foreign-key relationships |
| `indexes TABLE` | Show indexes and indexed columns |
| `show TABLE [--limit N] [--page N]` | Browse table rows with pagination |
| `query SELECT ...` | Execute a read-only SQL query |
| `sequences [search]` | List sequences, optionally filtered |
| `sequence-info NAME` | Show sequence properties |
| `users [search]` | List database users, optionally filtered |
| `user-info NAME` | Show account information |
| `user-roles NAME` | Show roles granted to a user |
| `user-privileges NAME` | Show system privileges granted to a user |
| `constraints TABLE` | Show table constraints |
| `view-definition VIEW` | Show a view's SQL definition |
| `clear` | Clear the terminal |
| `exit` | Exit OracleLens |

**Note:** Metadata visibility depends on the connected Oracle account and its privileges. Some commands may return empty results or permission errors if the account does not have access to the relevant metadata.

## 🗄️ Database Persistence & Management

The Oracle database data is persisted using a Docker volume named `oracle_data`, allowing database files to survive container restarts and removal of the container.

**Stop the database:**

```bash
docker-compose down
```

**Stop the database and remove its persisted data:**

```bash
docker-compose down -v
```

⚠️ The second command permanently removes the Docker volume and its stored database data.

## 🔐 Security Notes

- The default `SYS` and `SYSTEM` password in the example Docker configuration is `SysPassword1`.
- Change default credentials before using the database in any production or exposed environment.
- Avoid using `SYS` and `SYSTEM` for regular development.
- Create a dedicated database user/schema for your application and development work.
- Store credentials in environment variables rather than hardcoding them.
- Grant only the database privileges required by your application.

## Additional Resources


- [Oracle Database 23ai](https://github.com/abdo1819/CCE-422-course-data)

- [Python-oracledb Documentation](https://python-oracledb.readthedocs.io/)

## 👩‍💻 Author

**Omnia Ayman**

- GitHub: [@omnianasa](https://github.com/omnianasa)

---

**OracleLens — Explore your Oracle Database, one command at a time.** 🔍