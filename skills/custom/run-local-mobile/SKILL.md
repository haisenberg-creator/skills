---
name: run-local-mobile
description: Run the local dev server exposed to the local network (LAN WiFi) for desktop and mobile phone access. Use when the user wants to test on mobile, run the app on local WiFi, access dev server from phone, or share local server across devices.
---

Expose the project's local dev server to the LAN WiFi network, allowing mobile phones and other local devices to access it via LAN IP and QR code.

## Workflow

### Step 1: Framework & Port Legwork

Inspect workspace files (`package.json`, `vite.config.*`, `next.config.*`, `astro.config.*`, `expo`, `Makefile`, etc.) to determine:

- Framework type and target port (default Vite: `5173`, Next.js: `3000`, React Native/Expo: `8081`, Astro: `4321`, Python: `8000`).
- The host binding parameter required (`--host 0.0.0.0`, `-H 0.0.0.0`, `HOST=0.0.0.0`, or `--host`).

Completion criterion: Target port and host flag identified for the project stack.

### Step 2: Resolve LAN IP & Port Reachability Pre-Check

1. Detect the host machine's physical LAN IPv4 address (preferring Wi-Fi/Ethernet RFC1918 private addresses and excluding virtual adapters such as WSL, vEthernet, Hyper-V, Docker, Tailscale, VMware, and VirtualBox):

```bash
node -e "const os=require('os'); const skip=/vethernet|wsl|hyper-v|docker|tailscale|vmware|virtualbox|vbox|loopback|virbr|br-|tun|tap|utun|wg|zerotier/i; const phys=/wi-?fi|wlan|en0|eth|ethernet/i; const rfc1918=(a)=>/^(192\.168\.|10\.|172\.(1[6-9]|2\d|3[01])\.)/.test(a); const hits=[]; for(const [name,list] of Object.entries(os.networkInterfaces())){if(skip.test(name)) continue; for(const n of list||[]){if(n.family==='IPv4'&&!n.internal&&!/^(169\.254\.|100\.(6[4-9]|[7-9]\d|1[01]\d|12[0-7])\.)/.test(n.address)){hits.push({name,address:n.address,score:(rfc1918(n.address)?2:0)+(phys.test(name)?1:0)});}}} hits.sort((a,b)=>b.score-a.score); if(!hits.length){console.error('NO_LAN_IP'); process.exit(1);} console.log(hits[0].address);"
```

2. Before launching a new server, check whether `PORT` is already reachable on `<LAN_IP>` (bound to `0.0.0.0`/LAN) or only on `127.0.0.1` (localhost-only):

```bash
node -e "const net=require('net'); const probe=(h)=>new Promise(r=>{const s=net.connect(PORT,h,()=>{s.destroy();r(true);}); s.on('error',()=>r(false)); s.setTimeout(1000,()=>{s.destroy();r(false);});}); Promise.all([probe('<LAN_IP>'), probe('127.0.0.1')]).then(([lan,lo])=>{console.log(lan?'LAN_OCCUPIED':lo?'LOCALHOST_ONLY':'FREE');});"
```

- If **LAN_OCCUPIED**: A dev server is already reachable on the LAN interface at `<LAN_IP>:<PORT>`. Reuse it and proceed directly to Step 4 (QR Broadcast).
- If **LOCALHOST_ONLY**: The port is bound to `127.0.0.1` only and will not be reachable from a mobile phone on Wi-Fi. Do not assume reuse works: either restart the existing server bound to `0.0.0.0` (with user confirmation if needed), or pick a free port (such as `PORT + 1`) and launch the LAN-bound server on that port in Step 3.
- If **FREE**: Proceed to Step 3 on `PORT`.

Completion criterion: Physical LAN IP resolved and port bind state (`LAN_OCCUPIED`, `LOCALHOST_ONLY`, or `FREE`) determined.

### Step 3: Launch LAN Dev Server

Start the dev server as a long-running background process using your harness's background execution mode (do not block the foreground turn) with host binding set to `0.0.0.0`:

- **Vite / Astro** (npm, yarn, pnpm, or bun):
  `npm run dev -- --host 0.0.0.0` (or `npx vite --host 0.0.0.0`, `npx astro dev --host 0.0.0.0`)
- **Next.js** (npm, yarn, pnpm, or bun):
  `npm run dev -- -H 0.0.0.0` (or `npx next dev -H 0.0.0.0`)
- **Expo / React Native**:
  `npx expo start --lan`
- **Python**:
  `python -m http.server 8000 --bind 0.0.0.0`

If a fallback port was selected in Step 2, include the framework's port flag (for example, `--port <PORT>` for Vite/Astro or `-p <PORT>` for Next.js).

Completion criterion: Dev server launched in the background listening on `0.0.0.0` and reachable at `<LAN_IP>:<PORT>`.

### Step 4: QR Broadcast & Connection Details

1. Verify `<LAN_IP>` from Step 2 (re-run the Step 2 IPv4 detection command if you skipped Step 2).
2. Render the ASCII QR code in the terminal for mobile scanning:

```bash
npx -y qrcode-terminal "http://<LAN_IP>:<PORT>"
```

3. Display the exact LAN URL `http://<LAN_IP>:<PORT>` clearly in the output.

Completion criterion: LAN URL printed and ASCII QR code displayed in terminal output.
