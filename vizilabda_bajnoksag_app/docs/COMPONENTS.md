## UI komponensek és navigáció – Vízilabda Bajnokság App

### 1. Navigációs térkép (egyszerű vázlat)

Az app alapvetően egy **bottom navigation**-re vagy **tab bar**-ra épülhet 3–4 fő nézettel:

- **Fő navigációs elemek**
  - `Meccsek` (MatchListScreen)
  - `Tabella` (StandingsScreen)
  - `Góllövőlista` (TopScorersScreen)
  - `Admin` (AdminHomeScreen) – csak admin szerepkörrel látható

- **Részletes navigációs útvonalak**
  - `Meccsek` → `Mérkőzés részletek`
    - `MatchListScreen` → `MatchDetailScreen`
  - `Tabella` → (opcionálisan) `Csapat részletek`
    - `StandingsScreen` → `TeamDetailScreen`
  - `Góllövőlista` → (opcionálisan) `Játékos részletek`
    - `TopScorersScreen` → `PlayerDetailScreen`
  - `Admin` alnézetek:
    - `AdminHomeScreen`
      - → `MatchEditScreen` (új mérkőzés / meglévő szerkesztése)
      - → `TeamEditScreen` (csapat létrehozása / szerkesztése)
      - → `PlayerEditScreen` (játékos létrehozása / szerkesztése)
      - → `EventEditScreen` (események/gólok rögzítése egy mérkőzéshez)

Az első verzióhoz elég, ha:

- van egy **fő navigáció** (`Meccsek – Tabella – Góllövőlista`),
- a `Mérkőzés részletek` nézet modal vagy új képernyő formájában nyílik meg.

### 2. Főbb UI komponensek

#### 2.1. Meccslista és meccskártya

- **`MatchListScreen`**
  - Scrollozható lista az aktuális / teljes bajnokság mérkőzéseivel.
  - Fejlécben szűrés (pl. "Összes", "Közelgő", "Lezajlott") – opcionális.

- **`MatchCard` komponens**
  - Megjelenített elemek:
    - Hazai csapat neve + logó
    - Vendég csapat neve + logó
    - Dátum és kezdési idő
    - Helyszín (rövidítve)
    - Eredmény vagy állapot:
      - Közelgő: "VS" vagy "– : –"
      - Befejezett: "Hazai gólok : Vendég gólok"
  - Interakció:
    - Tappolásra → navigáció `MatchDetailScreen`-re.

#### 2.2. Mérkőzés részletező nézet

- **`MatchDetailScreen`**
  - Fejléc: két csapat neve + eredmény.
  - Tartalom:
    - Alap adatok: dátum, idő, helyszín, állapot.
    - Negyedenkénti eredmény (ha rendelkezésre áll).
    - **Góllista / eseménylista**:
      - Listaelemek:
        - Időpont / perc
        - Játékos neve
        - Csapat neve vagy csapat ikonja
        - Esemény típusa (pl. gól ikon).

#### 2.3. Tabella nézet

- **`StandingsScreen`**
  - Scrollozható lista a csapatokkal.
  - Fejléc sor a magyarázó címkékkel (Pl. "H." = helyezés, "M" = meccs, "GY" = győzelem, "D" = döntetlen, "V" = vereség, "GK" = gólkülönbség, "P" = pontok).

- **`StandingsRow` komponens (tabella-sor)**
  - Megjelenített elemek:
    - Helyezés (sorszám)
    - Csapat neve + logó (rövid név, hogy elférjen)
    - Lejátszott meccsek száma
    - Győzelem / döntetlen / vereség (pl. "10 / 2 / 3" vagy oszlopokban)
    - Gólkülönbség (lőtt–kapott)
    - Pontok száma (kiemelve, félkövérrel)
  - Interakció:
    - Opcionálisan: tappolás `TeamDetailScreen`-re.

#### 2.4. Góllövőlista nézet

- **`TopScorersScreen`**
  - Ranglista jellegű lista a játékosokról.
  - Opcionális szűrők:
    - Csapat szerinti szűrés (dropdown).

- **`TopScorerRow` komponens**
  - Megjelenített elemek:
    - Helyezés
    - Játékos neve
    - Csapat neve / logó
    - Lőtt gólok száma (kiemelten)
  - Interakció:
    - Opcionálisan: tappolás `PlayerDetailScreen`-re.

#### 2.5. Admin nézetek – alap komponensek

- **`AdminHomeScreen`**
  - Egyszerű menü kártyákkal vagy listával:
    - "Mérkőzések kezelése"
    - "Csapatok kezelése"
    - "Játékosok kezelése"
    - "Események / Góllövők rögzítése"

- **`AdminFormCard` / `AdminFormScreen` komponensek**
  - Új rekord létrehozására / szerkesztésére szolgáló űrlapok:
    - Szövegmezők (TextField)
    - Dátum/idő választó
    - Legördülő listák csapat és játékos választáshoz
    - Mentés / Mégse gombok

### 3. Összefoglaló

- **Navigáció**: alsó tab bar 3 fő nézettel (`Meccsek`, `Tabella`, `Góllövőlista`) + opcionális `Admin` menüpont.
- **Fő UI komponensek**:
  - `MatchCard` és `MatchDetailScreen` – a meccsek kezelésére, megjelenítésére.
  - `StandingsRow` és `StandingsScreen` – a tabellához.
  - `TopScorerRow` és `TopScorersScreen` – a góllövőlistához.
  - `AdminHomeScreen` és admin űrlap-komponensek – az adatok karbantartásához.

Ezek a komponensek egyszerű, de jól bővíthető alapot adnak a Flutter UI felépítéséhez, és jól illeszkednek a már definiált specifikációhoz és adatmodellhez.

