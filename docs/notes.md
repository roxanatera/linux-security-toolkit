# 📓 Linux Learning Notes
> Personal notes from KodeKloud - Linux Basics & Security Course  
> Notas personales del curso Linux Basics & Security de KodeKloud

---

## Module 1 · Introduction ✅

### Key concepts / Conceptos clave
- Linux is an open-source operating system kernel created by Linus Torvalds in 1991
- Distributions (distros): Ubuntu, CentOS, Debian, Fedora, Arch...
- Everything in Linux is a file
- Linux is case-sensitive

### Commands learned / Comandos aprendidos
```bash
uname -r          # Kernel version / Versión del kernel
uname -a          # Full system info / Info completa del sistema
uptime            # System uptime / Tiempo encendido
hostname          # System hostname / Nombre del host
whoami            # Current user / Usuario actual
pwd               # Print working directory / Directorio actual
```

---

## Module 2 · Working with Shell I ✅

### Key concepts / Conceptos clave
- Shell is the interface between user and kernel
- Bash (Bourne Again Shell) is the most common shell
- Command structure: `command [options] [arguments]`
- Absolute vs relative paths

### Commands learned / Comandos aprendidos
```bash
ls -la            # List files with details / Listar archivos con detalles
cd /path          # Change directory / Cambiar directorio
mkdir folder      # Create directory / Crear carpeta
rm -rf folder     # Remove directory / Eliminar carpeta
cp file dest      # Copy file / Copiar archivo
mv file dest      # Move/rename file / Mover/renombrar archivo
cat file          # Show file content / Ver contenido de archivo
less file         # Paginate file / Paginar archivo
head -n 10 file   # First 10 lines / Primeras 10 líneas
tail -n 10 file   # Last 10 lines / Últimas 10 líneas
grep "text" file  # Search in file / Buscar en archivo
find / -name file # Find file / Buscar archivo
```

---

## Module 3 · Linux Core Concepts ✅

### Key concepts / Conceptos clave
- Linux filesystem hierarchy: `/`, `/home`, `/etc`, `/var`, `/tmp`, `/usr`, `/bin`
- Everything is a file: regular files, directories, symlinks, devices
- Inodes: data structure storing file metadata
- Hard links vs soft links (symlinks)
- Processes: PID, PPID, foreground, background

### Commands learned / Comandos aprendidos
```bash
df -h             # Disk usage / Uso del disco
du -sh folder     # Folder size / Tamaño de carpeta
lsblk             # List block devices / Listar dispositivos
mount             # Show mounts / Ver montajes
ps aux            # List processes / Listar procesos
top               # Real-time processes / Procesos en tiempo real
kill PID          # Kill process / Matar proceso
ln -s src dest    # Create symlink / Crear enlace simbólico
file filename     # File type / Tipo de archivo
```

---

## Module 4 · Package Management ✅

### Key concepts / Conceptos clave
- Package managers: apt (Debian/Ubuntu), yum/dnf (RHEL/CentOS), pacman (Arch)
- Repositories: sources where packages are downloaded from
- Dependencies: packages that other packages need to work
- `.deb` packages for Debian-based systems

### Commands learned / Comandos aprendidos
```bash
sudo apt update              # Update package list / Actualizar lista
sudo apt upgrade             # Upgrade packages / Actualizar paquetes
sudo apt install package     # Install package / Instalar paquete
sudo apt remove package      # Remove package / Eliminar paquete
sudo apt autoremove          # Remove unused / Eliminar no usados
dpkg -i package.deb          # Install .deb file / Instalar .deb
dpkg -l                      # List installed / Listar instalados
apt search package           # Search package / Buscar paquete
apt show package             # Package info / Info del paquete
```

---

## Module 5 · Working with Shell II ✅

### Key concepts / Conceptos clave
- I/O Redirection: stdin (0), stdout (1), stderr (2)
- Pipes: connect output of one command to input of another
- Shell variables and environment variables
- Bash scripting basics: shebang, variables, conditionals, loops

### Commands learned / Comandos aprendidos
```bash
command > file        # Redirect stdout / Redirigir salida
command >> file       # Append stdout / Añadir salida
command 2> file       # Redirect stderr / Redirigir errores
command &> file       # Redirect all / Redirigir todo
cmd1 | cmd2           # Pipe / Tubería
echo $HOME            # Print variable / Imprimir variable
export VAR=value      # Set env variable / Definir variable
env                   # List env variables / Listar variables
alias ll='ls -la'     # Create alias / Crear alias
history               # Command history / Historial
```

### Bash scripting basics / Fundamentos de scripting
```bash
#!/bin/bash           # Shebang line

# Variables
NAME="Julia"
echo "Hello $NAME"

# Conditionals
if [ -f "/etc/passwd" ]; then
  echo "File exists"
fi

# Loops
for i in 1 2 3; do
  echo "Number: $i"
done
```

---

## Module 6 · Networking ✅

### Key concepts / Conceptos clave
- IP addresses: IPv4 and IPv6
- Subnets and CIDR notation
- DNS: Domain Name System
- TCP vs UDP protocols
- Ports: well-known (0-1023), registered (1024-49151)
- Common ports: 22 (SSH), 80 (HTTP), 443 (HTTPS), 21 (FTP)

### Commands learned / Comandos aprendidos
```bash
ip addr show          # Show IP addresses / Ver IPs
ip route              # Show routing table / Ver rutas
ping host             # Test connectivity / Probar conectividad
traceroute host       # Trace route / Trazar ruta
nslookup domain       # DNS lookup / Consulta DNS
dig domain            # DNS info / Info DNS
ss -tuln              # Show ports / Ver puertos
curl url              # HTTP request / Petición HTTP
wget url              # Download file / Descargar archivo
ssh user@host         # SSH connection / Conexión SSH
scp file user@host:   # Copy via SSH / Copiar por SSH
```

---

## Module 7 · Security and File Permissions 🔄 (14%)

### Key concepts / Conceptos clave
- File permissions: read (r=4), write (w=2), execute (x=1)
- Permission groups: owner, group, others
- Octal notation: `chmod 755 file`
- Special bits: SUID, SGID, Sticky bit
- `umask`: default permission mask

### Commands learned / Comandos aprendidos
```bash
ls -la                # View permissions / Ver permisos
chmod 755 file        # Change permissions / Cambiar permisos
chmod +x file         # Add execute / Añadir ejecución
chown user file       # Change owner / Cambiar propietario
chgrp group file      # Change group / Cambiar grupo
umask                 # View default mask / Ver máscara
```

### Permission table / Tabla de permisos
```
rwx rwx rwx = 777  (full permissions / permisos totales)
rwx r-x r-x = 755  (standard executable / ejecutable estándar)
rw- r-- r-- = 644  (standard file / archivo estándar)
rw- rw- --- = 660  (owner+group write / escritura owner+grupo)
```

---

## 📌 Pending modules / Módulos pendientes

- [ ] Module 8 · Service Management with Systemd
- [ ] Module 9 · Storage in Linux  
- [ ] Module 10 · The Client Demonstration

---

*Notes updated as course progresses · Notas actualizadas conforme avanza el curso*
