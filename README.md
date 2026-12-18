
# Containerized IT Support Solution

## 1. Projectomschrijving

Dit project bevat een gecontaineriseerde IT-supportomgeving,
opgebouwd met Docker Compose.

De omgeving bestaat uit vijf services:

- GLPI: Ticketing systeem
- BookStack: Knowledge Base
- MariaDB: Centrale database
- Uptime Kuma: Monitoring en statuspagina
- Caddy: Reverse proxy en HTTPS

## 2. Architectuur

Alle services worden beheerd via één Docker Compose-bestand.

De omgeving gebruikt twee Docker-netwerken:

- frontend: communicatie met de webapplicaties
- backend: interne databasecommunicatie

MariaDB is uitsluitend verbonden met het backend-netwerk.µ

Caddy fungeert als reverse proxy en verzorgt de HTTPS-verbindingen naar de webapplicaties via de internet domeinnamen.

Docker-volumes zorgen ervoor dat belangrijke gegevens behouden blijven wanneer containers opnieuw worden aangemaakt.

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
### Stap 5: DNS configureren

Open hosts als administrator:

```bash
C:\Windows\System32\drivers\etc\hosts
```
Voeg volgende configuratie toe aan de Windows-client (vervang het IP-adres door dat van de Ubuntu-server):

```bash
IP_ADRES glpi.home.arpa
IP_ADRES bookstack.home.arpa
IP_ADRES status.home.arpa
```

### Stap 6: HTTPS-certificaat installeren

Caddy gebruikt een interne Certificate Authority om TLS-certificaten aan te maken.

Exporteer het publieke rootcertificaat op Ubuntu:

```bash
docker compose exec -T caddy \
  cat /data/caddy/pki/authorities/local/root.crt \
  > ~/caddy-root.crt
```

Installeer het certificaat op de Windows-client als Trusted Root Certification Authority.

## 5. Applicaties

| Applicatie | URL |
|---|---|
| GLPI | https://glpi.home.arpa |
| BookStack | https://bookstack.home.arpa |
| Uptime Kuma | https://status.home.arpa |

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