## Adatmodell – Vízilabda Bajnokság

### 1. Entitások

- **Bajnokság**
  - Az egész versenysorozatot reprezentálja (pl. "2024/25-ös Vízilabda Bajnokság").
  - **Fő mezők (példák)**:
    - `id`
    - `nev`
    - `evad` (pl. 2024/25)
    - `kezdes_datum`
    - `vege_datum`

- **Csapat**
  - Egy bajnokságban induló vízilabda csapat.
  - **Fő mezők**:
    - `id`
    - `nev`
    - `logo_url` (opcionális)
    - `varos` (opcionális)

- **Játékos**
  - Egy adott csapat játékosa.
  - **Fő mezők**:
    - `id`
    - `nev`
    - `mezszam`
    - `poszt` (opcionális)

- **Mérkőzés**
  - Két csapat közötti bajnoki meccs.
  - **Fő mezők**:
    - `id`
    - `bajnoksag_id`
    - `hazai_csapat_id`
    - `vendeg_csapat_id`
    - `datum_ido`
    - `helyszin`
    - `allapot` (közelgő / folyamatban / befejezett)
    - `hazai_golok`
    - `vendeg_golok`

- **Esemény**
  - Egy mérkőzésen történt esemény (pl. gól, kiállítás, időkérés).  
    A jelen projekt fókusza elsősorban a gólokra vonatkozik, de a modell bővíthető.
  - **Fő mezők**:
    - `id`
    - `merkozes_id`
    - `jatekos_id` (opcionális, pl. gólhoz kötelező, kiállításhoz is használható)
    - `csapat_id` (melyik csapathoz köthető az esemény)
    - `tipus` (pl. GÓL, KIÁLLÍTÁS, IDŐKÉRÉS – enum jellegű)
    - `perc` vagy `ido` (opcionális, a mérkőzés adott időpontja)
    - `megjegyzes` (szabad szöveges leírás, opcionális)

### 2. Kapcsolatok

- **Bajnokság – Csapat**
  - Egy bajnokságban több csapat indulhat.
  - **Kapcsolat**: `Bajnokság 1 : N Csapat`
    - Egy `Bajnokság` több `Csapat` rekordot tartalmazhat.
    - Egy `Csapat` egy konkrét `Bajnokság`-hoz tartozik (egyszerűsített modell).
  - Ha később több bajnokságban is indulhat ugyanaz a csapat entitás, akkor bevezethető egy kapcsolótábla (N:M), de az első verzióban elég az 1:N kapcsolat.

- **Csapat – Játékos**
  - Egy csapatnak több játékosa van.
  - **Kapcsolat**: `Csapat 1 : N Játékos`
    - Egy `Csapat` több `Játékos`-t tartalmazhat.
    - Egy `Játékos` egy csapathoz tartozik a bajnokság során.
  - Ha bonyolultabb modell kell (pl. igazolási rendszer, több csapatban is megfordul egy játékos), akkor külön történeti táblával bővíthető.

- **Bajnokság – Mérkőzés**
  - Egy bajnokságban sok mérkőzés van.
  - **Kapcsolat**: `Bajnokság 1 : N Mérkőzés`
    - Egy `Mérkőzés` pontosan egy `Bajnokság`-hoz tartozik.

- **Csapat – Mérkőzés**
  - Egy mérkőzésen mindig két csapat vesz részt (hazai és vendég).
  - **Kapcsolat (logikailag)**: `Csapat 1 : N Mérkőzés` két irányban:
    - `hazai_csapat_id` mező: egy csapat sok mérkőzésen lehet hazai.
    - `vendeg_csapat_id` mező: egy csapat sok mérkőzésen lehet vendég.
  - Adatbázis szempontból ez két darab 1:N kapcsolat, de fogalmilag a `Csapat` és a `Mérkőzés` között egy **N:M** jellegű viszony áll fenn (egy csapat sok mérkőzést játszik, egy mérkőzésnek két csapata van).

- **Mérkőzés – Esemény**
  - Egy mérkőzéshez sok esemény tartozhat (pl. több gól, kiállítás, időkérés).
  - **Kapcsolat**: `Mérkőzés 1 : N Esemény`
    - Egy `Esemény` pontosan egy `Mérkőzés`-hez kötődik.

- **Játékos – Esemény**
  - Bizonyos eseménytípusok (pl. gól, kiállítás) konkrét játékoshoz kötődnek.
  - **Kapcsolat**: `Játékos 1 : N Esemény`
    - Egy `Játékos` több `Esemény` résztvevője lehet (pl. több gólt lő egy meccsen / szezonban).
    - Egy `Esemény` legfeljebb egy `Játékos`-hoz kapcsolódik.

- **Csapat – Esemény**
  - Minden esemény egy csapathoz is köthető (pl. melyik csapat lőtte a gólt).
  - **Kapcsolat**: `Csapat 1 : N Esemény`
    - Egy `Csapat` több `Esemény`-t generálhat egy vagy több mérkőzésen át.

### 3. Kapcsolatok összefoglalása (röviden)

- `Bajnokság 1 : N Csapat`
- `Bajnokság 1 : N Mérkőzés`
- `Csapat 1 : N Játékos`
- `Csapat 1 : N Mérkőzés` (hazai) – `hazai_csapat_id`
- `Csapat 1 : N Mérkőzés` (vendég) – `vendeg_csapat_id`
- Fogalmilag: `Csapat N : M Mérkőzés`
- `Mérkőzés 1 : N Esemény`
- `Játékos 1 : N Esemény`
- `Csapat 1 : N Esemény`

Ez az adatmodell jól támogatja:

- a **tabella** számítását (mérkőzések eredményei alapján csapatstatisztikák),
- a **góllövőlista** generálását (gól típusú események + játékos kapcsolata),
- a **meccs részletező nézetet** (mérkőzéshez tartozó események listázása).

