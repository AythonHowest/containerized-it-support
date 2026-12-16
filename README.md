
# Containerized IT Support Solution

## 1. Projectomschrijving

Dit project bevat een gecontaineriseerde IT-supportomgeving,
opgebouwd met Docker Compose.

De omgeving bestaat uit vier services:

- GLPI: Ticketing systeem
- BookStack: Knowledge Base
- MariaDB: Centrale database
- Uptime Kuma: Monitoring en statuspagina

## 2. Architectuur

Alle services worden beheerd via één Docker Compose-bestand.

De omgeving gebruikt twee Docker-netwerken:

- frontend: communicatie met de webapplicaties
- backend: interne databasecommunicatie

MariaDB is uitsluitend verbonden met het backend-netwerk.

## 3. Vereisten

- Ubuntu Server 24.04 LTS
- Docker Engine
- Docker Compose Plugin
- Minimaal 4 GB RAM (8 GB aanbevolen)

## 4. Installatie

### Stap 1: Environment configureren

```bash
cp .env.example .env
nano .env
```

Vul de nodige wachtwoorden in.

Genereer een unieke BookStack APP_KEY met:

```bash
docker run --rm \
  --entrypoint /bin/bash \
  lscr.io/linuxserver/bookstack:latest appkey
```

Vul ook het IP-adres van de Docker-host in bij SERVER_HOST.

### Stap 2: Database initialisatiescript uitvoerbaar maken

```bash
chmod +x database/init/01-create-databases.sh
```

### Stap 3: Configuratie controleren

```bash
docker compose config
```

### Stap 4: Volledige omgeving starten

```bash
docker compose up -d
```

## 5. Applicaties

| Applicatie | URL |
|---|---|
| GLPI | http://SERVER_IP:8080 |
| BookStack | http://SERVER_IP:8081 |
| Uptime Kuma | http://SERVER_IP:3001 |

## 6. Beheer

Containers bekijken:

```bash
docker compose ps
```

Logs bekijken:

```bash
docker compose logs -f
```

Omgeving stoppen:

```bash
docker compose stop
```

Omgeving opnieuw starten:

```bash
docker compose start
```

Omgeving verwijderen:

```bash
docker compose down
```

Let op: named volumes blijven behouden bij docker compose down.

Verwijder nooit volumes met docker compose down -v
tenzij je bewust alle persistente gegevens wilt verwijderen.

## 7. Backups

Een databaseback-up maken:

```bash
./scripts/backup.sh
```

Een database herstellen:

```bash
./scripts/restore.sh backups/backup.sql
```

## 8. Troubleshooting

Containerstatus:

```bash
docker compose ps
```

Containerlogs:

```bash
docker compose logs SERVICE_NAME
```

Netwerken:

```bash
docker network ls
```

Volumes:

```bash
docker volume ls
```

Poorten:

```bash
sudo ss -ltnp
```