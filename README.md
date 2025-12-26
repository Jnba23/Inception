# Inception 🐳

A DevOps & system-administration project using **Docker** and **Docker Compose**, deployed and tested on a remote **AWS EC2** machine.

## 🎯 Objective
Create and orchestrate a full infrastructure composed of isolated services, each built from scratch using its own Dockerfile.  
Everything must run in containers, persist its data, and communicate only through an internal Docker network.

## ☁️ Deployment Experience
I used an **AWS EC2 instance** (Ubuntu) instead of a local machine to:
- Work in a real cloud-hosted environment
- Test deployment and networking as if shipping production code
- Handle SSL, ports, firewall & system services myself

To visualize and work comfortably on a remote instance, I discovered and used the **VNC protocol** to access a UI desktop environment through SSH tunneling — turning the EC2 box into a remote workstation.

## 🧱 Stack Structure
Core services:
- **Nginx** — reverse proxy + SSL/TLS
- **WordPress + PHP-FPM**
- **MariaDB** — persistent DB
- *(Bonus: Redis / Adminer / Portainer / static website)*

Each service:
- Has its own Dockerfile
- Uses volumes for persistent data
- Runs inside a shared custom Docker network

## 🧰 Run
```bash
make
docker compose up --build
```
## 📂 Layout
```bash
inception/
├── srcs/
│   ├── docker-compose.yml
│   ├── requirements/
│   │   ├── nginx/
│   │   ├── wordpress/
│   │   ├── mariadb/
│   │   └── bonus/
│   │   │     ├── portainer/
│   │   │     ├── Adminer/
│   │   │     ├── Redis/
│   │   │     |── Static_Website/
│   │   │     └── Ftp/
│   └── .env
└── Makefile
```
## 📝 What I Learned
- Dockerfiles & Docker Compose orchestration
- Network isolation, volumes, reverse proxies, SSL
- Remote deployment on AWS EC2
- Using VNC over SSH to manage a remote Linux desktop
