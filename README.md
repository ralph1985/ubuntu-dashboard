# ubuntu-dashboard

Dashboard minimalista para Ubuntu en terminal. Es un único script Bash pensado
para cargarse rápido, no romper si falta algún comando y convivir bien con
Powerlevel10k.

```text
🐧 Ubuntu 26.04 LTS          ⚡ 2h 6m
──────────────────────────────────────
🔋 Batería  22% Descargando
🧠 RAM      7,2 / 16 GB
💾 /        37%   30 / 85 GB
🏠 /home    5%    2 / 61 GB
🔥 Firewall Inactivo
☁ Snapshot Hoy 09:54
```

## Qué muestra

- Versión de Ubuntu.
- Batería con estado traducido al español.
- RAM en GB.
- Disco `/` y `/home` si están en particiones distintas.
- Uptime resumido.
- Firewall mediante `systemctl is-active ufw`.
- Tailscale, solo si existe y responde rápido.
- Git, solo si se ejecuta dentro de un repositorio.
- Último snapshot de Timeshift con caché de 30 minutos.

## Requisitos

No instala paquetes ni necesita `sudo`.

Usa comandos estándar del sistema cuando están disponibles. Algunas líneas son
opcionales y se ocultan si el comando no existe o no responde:

- `git`
- `tailscale`
- `timeshift`
- `systemctl`

## Instalación

```bash
./install.sh
```

El instalador:

- crea backup de `~/.local/bin/dashboard` si ya existe;
- instala `dashboard` en `~/.local/bin/dashboard`;
- no modifica `~/.zshrc`;
- no usa `sudo`.

Instalación manual equivalente:

```bash
install -Dm755 dashboard ~/.local/bin/dashboard
```

## Uso

```bash
dashboard
```

Si quieres que aparezca al abrir una terminal, añade tú mismo `dashboard` a tu
configuración de shell. Este proyecto no modifica automáticamente archivos como
`~/.zshrc`.
