# 🐧 Linux Security Toolkit

> **[ES]** Colección de scripts Bash para auditoría y seguridad en sistemas Linux  
> **[EN]** Collection of Bash scripts for auditing and security on Linux systems

![Linux](https://img.shields.io/badge/Linux-Ubuntu-orange?style=flat-square&logo=ubuntu)
![Bash](https://img.shields.io/badge/Bash-Scripts-green?style=flat-square&logo=gnu-bash)
![Security](https://img.shields.io/badge/Security-Audit-red?style=flat-square&logo=shield)
![Status](https://img.shields.io/badge/Status-In%20Progress-cyan?style=flat-square)

---

## 🇪🇸 Español

### Sobre el proyecto

Este repositorio es parte de mi aprendizaje práctico de Linux y ciberseguridad. Contiene scripts Bash que automatizan tareas comunes de auditoría y seguridad en sistemas Linux, documentando lo aprendido en el curso **Linux Basics & Security** de KodeKloud.

### 📁 Estructura

```
linux-security-toolkit/
├── scripts/
│   ├── check_permissions.sh   # Detecta permisos peligrosos en el sistema
│   ├── network_info.sh        # Muestra información detallada de red
│   └── user_audit.sh          # Audita usuarios, grupos y privilegios
├── docs/
│   └── notes.md               # Notas de aprendizaje por módulo
└── README.md
```

### 🛠️ Scripts disponibles

#### 🔐 `check_permissions.sh`
Analiza el sistema en busca de permisos peligrosos:
- Archivos con bit SUID y SGID activo
- Archivos con escritura pública (world-writable)
- Archivos sin propietario
- Permisos de `/etc/passwd` y `/etc/shadow`

```bash
chmod +x scripts/check_permissions.sh
sudo ./scripts/check_permissions.sh
```

#### 🌐 `network_info.sh`
Muestra información completa de red del sistema:
- Hostname e IPs
- Gateway y DNS
- Conexiones activas y puertos abiertos
- Estado del firewall (ufw)
- Test de conectividad

```bash
chmod +x scripts/network_info.sh
./scripts/network_info.sh
```

#### 👥 `user_audit.sh`
Audita usuarios y privilegios del sistema:
- Lista todos los usuarios y grupos
- Usuarios con shell de login
- Usuarios con privilegios sudo
- Últimos accesos y fallos de login
- Cuentas con contraseña vacía

```bash
chmod +x scripts/user_audit.sh
sudo ./scripts/user_audit.sh
```

### 🚀 Uso rápido

```bash
# Clonar el repositorio
git clone git@github.com:roxanatera/linux-security-toolkit.git
cd linux-security-toolkit

# Dar permisos de ejecución a todos los scripts
chmod +x scripts/*.sh

# Ejecutar auditoría completa
sudo ./scripts/check_permissions.sh
./scripts/network_info.sh
sudo ./scripts/user_audit.sh
```

### 📚 Módulos completados en KodeKloud

| Módulo | Estado |
|--------|--------|
| Introduction | ✅ Completado |
| Working with Shell I | ✅ Completado |
| Linux Core Concepts | ✅ Completado |
| Package Management | ✅ Completado |
| Working with Shell II | ✅ Completado |
| Networking | ✅ Completado |
| Security and File Permissions | 🔄 En progreso (14%) |
| Service Management with Systemd | ⏳ Pendiente |
| Storage in Linux | ⏳ Pendiente |
| The Client Demonstration | ⏳ Pendiente |

### ⚠️ Advertencia

Estos scripts son para uso educativo y en sistemas propios. Ejecutar auditorías de seguridad en sistemas sin autorización es ilegal.

---

## 🇬🇧 English

### About the project

This repository is part of my practical Linux and cybersecurity learning journey. It contains Bash scripts that automate common auditing and security tasks on Linux systems, documenting what I've learned in the **Linux Basics & Security** course on KodeKloud.

### 🛠️ Available scripts

#### 🔐 `check_permissions.sh`
Scans the system for dangerous permissions:
- Files with SUID and SGID bits set
- World-writable files
- Files with no owner
- `/etc/passwd` and `/etc/shadow` permissions

#### 🌐 `network_info.sh`
Displays complete network information:
- Hostname and IP addresses
- Gateway and DNS servers
- Active connections and open ports
- Firewall status (ufw)
- Connectivity test

#### 👥 `user_audit.sh`
Audits users and system privileges:
- Lists all users and groups
- Users with login shell
- Users with sudo privileges
- Last logins and failed attempts
- Accounts with empty passwords

### 🚀 Quick start

```bash
# Clone the repository
git clone git@github.com:roxanatera/linux-security-toolkit.git
cd linux-security-toolkit

# Make all scripts executable
chmod +x scripts/*.sh

# Run full audit
sudo ./scripts/check_permissions.sh
./scripts/network_info.sh
sudo ./scripts/user_audit.sh
```

### 📚 KodeKloud modules progress

| Module | Status |
|--------|--------|
| Introduction | ✅ Complete |
| Working with Shell I | ✅ Complete |
| Linux Core Concepts | ✅ Complete |
| Package Management | ✅ Complete |
| Working with Shell II | ✅ Complete |
| Networking | ✅ Complete |
| Security and File Permissions | 🔄 In progress (14%) |
| Service Management with Systemd | ⏳ Pending |
| Storage in Linux | ⏳ Pending |
| The Client Demonstration | ⏳ Pending |

### ⚠️ Warning

These scripts are for educational use and on your own systems only. Running security audits on systems without authorization is illegal.

---

### 👩‍💻 About me

Junior web developer training in cybersecurity and Linux.

- 📍 Seville, Spain
- 🐙 [GitHub](https://github.com/roxanatera)
- 💼 [LinkedIn](https://linkedin.com/in/julia-roxana-natera)
- 📧 jrnt17@gmail.com

---

<p align="center">Made with 🐧 and ☕ by Julia Roxana Natera</p>
