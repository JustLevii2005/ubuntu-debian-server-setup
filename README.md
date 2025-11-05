# Ubuntu / Debian Server Setup Script

Ez a script azért készült, mert szerettem volna egyszerűen beállítani egy új Ubuntu vagy Debian szervert az alapvető eszközökkel.  
A célom az volt, hogy ne kelljen minden egyes alkalommal külön külön telepíteni ezeket a csomagokat, hanem egyetlen script automatikusan elvégezze.

---

##  Mit telepít a script és miért?

### Alapok
- **mc (Midnight Commander)** – terminálos fájlkezelő, nagyon hasznos gyors navigáláshoz
- **htop** – folyamatfigyelő, valós idejű CPU/memória monitorozás
- **nano / vim** – szövegszerkesztők, konfigurációs fájlok szerkesztéséhez
- **curl / wget** – fájlok letöltésére szolgáló parancssori eszközök
- **zip / unzip** – tömörített fájlok kezelése
- **tar** – archívumok csomagolása/kicsomagolása (pl: .tar.gz)
- **git** – verziókezelő rendszer, GitHubhoz elengedhetetlen

###  Hálózati eszközök
- **net-tools** – régi, de fontos hálózati parancsok (pl: "ifconfig", "netstat")
- **iproute2** – modern hálózati eszközök (pl: "ip addr", "ip route")
- **traceroute** – hálózati útvonalak elemzése
- **nmap** – port és hálózatvizsgáló eszköz (admin célokra)
- **dnsutils** – DNS lekérdezések ("dig", "nslookup")
- **netcat (nc)** – kapcsolattesztelés, hálózati hibakeresés
- **openssh-server** – SSH hozzáférés engedélyezése a szerverhez

###  Biztonság
- **ufw (Uncomplicated Firewall)** – egyszerű tűzfalbeállító eszköz
  - A script automatikusan engedélyezi az SSH portot és bekapcsolja az UFW-t
- **fail2ban** *(opcionális, később bővíthető)* – brute force támadások elleni védelem

### Egyéb hasznos eszközök
- **lsb-release** – disztribúció-információk megjelenítése
- **tree** – könyvtárstruktúra fastruktúraként való kilistázása
- **screen / tmux** – tartós terminál sessionök indításához
- **software-properties-common** – extra repositoryk egyszerű kezelése

---
## Mit csinál a script?
1. Frissíti a csomaglistát és a telepített szoftvereket
   (apt update && upgrade)
2. Telepíti a fent felsorolt eszközöket
3. Engedélyezi és bekapcsolja a tűzfalat (UFW)
4. Kiír egy visszajelzést, ha minden sikeresen lefutott
5. Ha valami hiba történik, akkor azonnal leáll a script

## Használat
1. Töltsd le a scriptet:
   wget https://raw.githubusercontent.com/JustLevii2005/ubuntu-debian-server-setup/main/setup.sh

2. Tedd futtathatóvá:
   chmod +x setup.sh

3. Futtasd rootként:
   sudo ./setup.sh

## Miért készült?

Tanulási céllal, hogy jobban megismerjem:

  - a Linux parancssori működését

  - a csomagkezelést (APT)

  - a Git és GitHub használatát

  - a szerverek alapbeállításait és biztonsági eszközeit

Ez volt az első saját scriptem, amit sikeresen feltöltöttem GitHubra SSH-val.
Egy egész napot vett igénybe, de közben rengeteget tanultam a Linuxról, verziókezelésről és a szerverkezeléséről.

## Összegzés
Ez a projekt számomra egy gyakorlati mérföldkő volt:
már nem csak használom a Linuxot, hanem értem is, mit csinálok.
Ez a projekt számomra egy gyakorlati mérföldkő volt:
már nem csak használom a Linuxot, hanem értem is, mit csinálok.
Következő célom, hogy továbbfejlesszem a scriptet automatizált konfigurációkkal, és kipróbáljam Debianon is.
