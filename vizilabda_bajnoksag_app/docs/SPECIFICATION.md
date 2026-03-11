## Vízilabda Bajnokság Mobilalkalmazás – Specifikáció

### 1. Cél

Az alkalmazás célja, hogy a vízilabda bajnokság mérkőzéseit, eredményeit és statisztikáit (tabella, góllövőlista) átlátható, mobilbarát felületen jelenítse meg, valamint adminisztrációs felületet biztosítson a szervezők (adminok) számára.

### 2. Fő funkciók

- **Meccsek kezelése és megjelenítése**
  - Mérkőzéslista az aktuális fordulóra és/vagy az egész szezonra.
  - Mérkőzés adatai:
    - Csapatok nevei és logói
    - Dátum, kezdési idő
    - Helyszín
    - Eredmény (hazai–vendég gólok)
    - Állapot: közelgő / folyamatban / befejezett
  - Mérkőzés részletező nézet:
    - Negyedenkénti eredmények (opcionális)
    - Gólszerzők listája (játékos neve, csapat, lőtt gólok száma)
    - Kiállítások, időpontok (ha szükséges a projekt későbbi fázisában).

- **Tabella (bajnoki állás)**
  - Csapatok rangsora a bajnokság szabályai alapján.
  - Megjelenítendő adatok csapatonként:
    - Helyezés
    - Csapat neve (és logója)
    - Lejátszott meccsek száma
    - Győzelem / döntetlen / vereség
    - Lőtt gólok – kapott gólok (gólkülönbség)
    - Pontok száma
  - Rendezés alapértelmezetten pontszám szerint, majd gólkülönbség / lőtt gólok szerint.
  - A tabella automatikusan frissül az új eredmények rögzítése után.

- **Góllövőlista**
  - Játékosok rangsora a lőtt gólok száma alapján.
  - Megjelenítendő adatok:
    - Helyezés
    - Játékos neve
    - Csapat neve
    - Lőtt gólok száma
  - Lehetőség keresésre / szűrésre csapat szerint (opcionális).

- **Általános funkciók**
  - Navigáció a fő menüpontok között:
    - Meccsek
    - Tabella
    - Góllövőlista
    - (Admin menü – csak admin szerepkörrel látható)
  - Alap szintű hibatűrés:
    - Üres állapotok kezelése (nincs még mérkőzés, nincs adat stb.).
    - Hálózati hiba esetén üzenet megjelenítése.

### 3. Felhasználói szerepkörök

#### 3.1. Szurkoló

A szurkoló az alap felhasználói szerep, aki csak olvasási jogokkal rendelkezik.

- **Jogosultságok és lehetőségek**
  - Meccsek listájának megtekintése.
  - Meccs részleteinek megtekintése.
  - Tabella megtekintése.
  - Góllövőlista megtekintése.
  - Opcionálisan:
    - Szűrés fordulók / csapatok szerint.
    - Alapvető beállítások (pl. téma, nyelv, értesítések – ha a projekt később bővül).

- **Korlátozások**
  - Nem módosíthat mérkőzésadatokat.
  - Nem vihet fel új meccset, csapatot vagy játékost.
  - Nem fér hozzá az admin felülethez.

#### 3.2. Admin

Az admin szerepkör a bajnokság szervezői / rendszergazdái számára van fenntartva. Ők felelnek az adatok karbantartásáért.

- **Jogosultságok és lehetőségek**
  - Meccsek kezelése:
    - Új mérkőzés létrehozása (csapatok, időpont, helyszín megadása).
    - Létező mérkőzés adatainak szerkesztése (időpont módosítása, helyszín változtatása stb.).
    - Mérkőzés eredményének rögzítése / frissítése.
  - Csapatok és játékosok kezelése (a projekt igényei szerint részletezve):
    - Új csapat felvétele / meglévő szerkesztése.
    - Játékosok felvétele csapatokhoz (név, mezszám, pozíció – opcionális).
  - Gólszerzők rögzítése:
    - Egy mérkőzéshez tartozó góllövők és gólok száma.
  - A tabella és a góllövőlista automatikusan számolódik a rögzített adatok alapján, az admin ezeket nem módosítja közvetlenül.

- **Korlátozások és biztonság**
  - Admin funkciók elérése csak hitelesítéssel (pl. bejelentkezés) – a pontos megvalósítás a projekt későbbi szakaszában definiálható.
  - Az admin felület nem érhető el szurkoló szerepkörrel.

### 4. Technikai megjegyzések (röviden)

- **Platform**: Flutter alapú mobilalkalmazás (Android / iOS támogatás).
- **Adatkezelés**:
  - Rövid távon lehet lokális mock/adatforrás is (pl. JSON, lokális DB), hosszú távon érdemes szerveroldali API-t használni.
- **Kiterjeszthetőség**:
  - A specifikáció úgy készült, hogy később könnyen bővíthető legyen (pl. értesítések, élő közvetítés, részletes statisztikák).

