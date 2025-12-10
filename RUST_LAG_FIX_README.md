# Rust Lag Fix - Lahendus ilma Windowsi uuesti paigaldamata

See skript aitab parandada Rust mängu laggimist ilma vajaduseta Windowsi uuesti paigaldada.

## Kiire kasutamine

1. **Topeltklõpsa** `rust-lag-fix.bat` failil
2. Oota, kuni skript töö lõpetab
3. Taaskäivita arvuti
4. Proovi Rust'i uuesti mängida

## Mida skript teeb?

1. ✅ Kustutab Rust cache failid
2. ✅ Kustutab Windows temp failid  
3. ✅ Kustutab Steam download cache
4. ✅ Avab Disk Cleanup'i
5. ✅ Näitab süsteemi staatust (RAM, kettaruum)

## Täiendavad sammud (käsitsi)

### 1. Kontrolli Rust failide terviklikkust Steam'is
- Avage Steam
- Paremklõpsake Rust'il
- Valige "Properties" → "Local Files" → "Verify integrity of game files"

### 2. Värskenda graafikakaarte draivereid

**NVIDIA:**
- Avage GeForce Experience või minge nvidia.com/drivers
- Laadige alla uusim draiver

**AMD:**
- Avage AMD Software või minge amd.com/support
- Laadige alla uusim draiver

### 3. Värskenda Windows
- Settings → Update & Security → Windows Update
- Installige kõik saadaolevad värskendused

### 4. Optimeeri Rust graafikaseadeid

Avage Rust → Settings → Graphics ja proovige:

- **Vähendage "Graphics Quality"** (nt "Simple" või "Good")
- **Lülitage välja "Parallax Mapping"**
- **Vähendage "Draw Distance"**
- **Vähendage "Shadow Quality"**
- **Lülitage välja "Water Quality"** (kui vaja)
- **Proovige DirectX 11/12 vahel** (Settings → Graphics → API)

### 5. Kontrolli mälukasutust

- Avage Task Manager (Ctrl + Shift + Esc)
- Sulge kõik tarbetud programmid
- Kontrolli, kas Rust'i käivitamisel on vähemalt 8GB vaba RAM'i

### 6. Kontrolli SSD vaba ruumi

- Rust vajab vähemalt **20GB vaba ruumi**
- Soovitatav on vähemalt **10-15% vaba ruumi** SSD-l
- Kui ruumi vähe, kustutage tarbetud failid või programmid

### 7. Lisa Rust antivirusi erandite hulka

- Avage oma antivirusi seaded
- Lisa erandite hulka:
  - `C:\Program Files (x86)\Steam\steamapps\common\Rust`
  - `C:\Program Files (x86)\Steam\steamapps\common\RustClient.exe`
  - Steam kaust üldiselt

### 8. Kontrolli Rust värskendusi

- Veenduge, et Rust on Steam'is täiesti värskendatud
- Mõnikord aitab mängu täielikult sulgeda ja uuesti avada

## Miks Rust laggab pärast pikka pausi?

1. **Windows värskendused** - Pärast pikka pausi võib olla palju ootavaid värskendusi
2. **Draiverid** - Graafikakaartide draivereid võib vaja värskendada
3. **Cache failid** - Vananenud cache failid võivad põhjustada probleeme
4. **Windows temp failid** - Kogunenud temp failid võivad aeglustada süsteemi
5. **Rust värskendused** - Mäng võib olla muutunud ja vajada uusi seadeid

## Kui probleem püsib

1. **Kontrolli Rust'i logisid:**
   - `%APPDATA%\Rust\logs\`

2. **Kontrolli Windows Event Viewer'it:**
   - Otsige vigu, mis on seotud Rust'i või graafikakaartidega

3. **Kontrolli temperatuuri:**
   - Kasuta programmi nagu MSI Afterburner või HWiNFO
   - Ülekuumenemine võib põhjustada laggimist

4. **Proovi Rust'i uuesti installida:**
   - Kustuta Rust Steam'is
   - Kustuta käsitsi Rust kaust
   - Installi uuesti

5. **Kontrolli Windows Power Settings:**
   - Settings → System → Power & sleep → Additional power settings
   - Valige "High performance"

## Soovitused jätkuvaks kasutamiseks

- **Käivita skript iga kuu** - See hoiab süsteemi puhtana
- **Värskenda draivereid regulaarselt** - Iga 2-3 kuu tagant
- **Kontrolli Windows värskendusi** - Vähemalt kord nädalas
- **Hoia SSD-l vaba ruumi** - Vähemalt 10-15% alati vaba

## Probleemide korral

Kui skript ei tööta või tekib vigu:
1. Käivita PowerShell administraatorina
2. Käivita: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`
3. Proovi skripti uuesti

---

**Märkus:** See skript ei kustuta teie mängu andmeid ega seadeid. See kustutab ainult ajutisi cache faile, mis võivad põhjustada laggimist.

