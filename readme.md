# GLPI — One-Command Install

Class assignment repo for running **GLPI** locally with a single command. No manual database setup, no extra config files.

## Contents

- [Install Docker](#install-docker)
- [Clone this repo](#clone-this-repo)
- [Run GLPI](#run-glpi)
- [Download size](#download-size)
- [Use locally](#use-locally)
- [Stop / reset](#stop--reset)

## Install Docker

Install **Docker Desktop** (includes Docker Compose):

| OS | Link |
|---|---|
| Windows | https://docs.docker.com/desktop/setup/install/windows-install/ |
| macOS | https://docs.docker.com/desktop/setup/install/mac-install/ |
| Linux | https://docs.docker.com/desktop/setup/install/linux/ |

Verify:

```bash
docker --version
docker compose version
```

## Clone this repo

```bash
git clone https://github.com/sammy-1000/glpi-assignment.git
cd glpi-assignment
```

## Run GLPI

```bash
docker compose up -d
```

First run pulls images and auto-installs GLPI (~2–3 min). Watch progress:

```bash
docker compose logs -f
```

## Download size

| Image | Size (approx.) |
|---|---|
| `glpi/glpi:latest` | ~330 MB |
| `mysql:8.4` | ~250 MB |
| **Total download** | **~580 MB** |

`glpi-init` reuses the GLPI image (no extra download). Volumes add ~200–500 MB after first run.

## Use locally

Open **http://localhost:8080**

| | |
|---|---|
| User | `glpi` |
| Password | `glpi` |

Change the password after first login.

## Stop / reset

```bash
docker compose down        # stop
docker compose down -v     # stop + delete all data
```

---

Thanks for using this setup. Good luck with the assignment!
