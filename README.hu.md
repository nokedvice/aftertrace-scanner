# Aftertrace SS vizsgálóprogram

Ellenőrző összegek és egy ellenőrző szkript ahhoz a programhoz, amit a játékosok futtatnak, ha egy FiveM vagy Minecraft szerver PC-ellenőrzést kér tőlük az Aftertrace SS-sel. Itt van leírva az is, mit olvas és mit küld el a program.

[English](README.md)

## Mit csinál

1. Beírod a szervertől kapott PIN-t. A program kiírja, mit fog megnézni.
2. Amíg el nem fogadod, semmit nem olvas a gépedről.
3. Cheatek nyomait keresi, majd egyetlen jelentést küld annak a szervernek, amelyik a vizsgálatot kérte. Közben csak az éppen futó lépés nevét és a haladást küldi.
4. A végén az „Elküldött adatok megnézése” gomb megnyitja a teljes jelentést. Fájlba is mentheted.
5. Kilép. Nem telepíti magát, nem indul a Windowszal, és nem marad a háttérben.

**Ezeket olvassa:** milyen programok futottak, mit töröltek vagy neveztek át; összeomlási jelentéseket, a tűzfal, a Defender és a videókártya programlistáit, és hogy milyen programokat és tömörített fájlokat nyitottak meg; mi indul a Windowszal; a meghajtókon lévő fájlok neve és típusa, valamint a programok, szkriptek és tömörített fájlok tartalma, ismert cheatek után; a játék saját fájljai, modjai, texture packjai és naplói; a futó játék memóriája; Windows beállítások, eszközök, driverek, eseménynaplók; az egérprogramok makrói; van-e VPN program a gépen; Steam és Discord fiókok azonosítója és neve, a Rockstar-fiók azonosítója és a játékban használt név; a böngésző előzményeiből az ismert cheat oldalak.

**A jelentésben** a találatok vannak, nem a fájljaid. A Windows felhasználóneved helyére `user1` kerül. A hardverazonosítók csak sózott hash formában mennek ki. Képernyőkép csak akkor készül, ha a szerver kérte, és ezt az elfogadás előtt kiírja.

**Soha nem küld** jelszót, tokent, üzenetet, fájlt, és a böngésző előzményeiből sem mást, csak az ismert cheat oldalak egyezéseit.

**A gépeden nem változtat.** Egyetlen dolgot ír: a böngésző előzményeinek ideiglenes másolatát, amit olvasás után rögtön töröl. A jelentés csak akkor kerül a gépedre, ha te elmented.

## A letöltött program ellenőrzése

A panel a fájl végére írja a saját címét és az ablak nyelvét, ezért a teljes fájl ellenőrző összege szerverenként más. Ez a szkript kihagyja és kiírja ezt a részt, a többit pedig összeveti a közzétett [ellenőrző összeggel](SHA256SUMS). A programot nem futtatja:

```
powershell -ExecutionPolicy Bypass -File verify.ps1 C:\hely\atrace.exe
```

## Miért nincs itt a forráskód

Mert abból a cheatek készítői látnák, mit kell elkerülniük, és bárki lemásolhatná a programot. A felismerési szabályok a PIN beírása után jönnek a szervertől, és csak a memóriában vannak. Keresőkifejezések: azt döntik el, melyik egyezés kerül a jelentésbe, futtatni semmit nem tudnak.

## Jogok

A program nem nyílt forráskódú, minden jog fenntartva. A `verify.ps1` szkriptet szabadon használhatod és továbbadhatod.

Az Aftertrace SS független szolgáltatás. Nem áll kapcsolatban a FiveM-mel, a Cfx.re-vel, a Rockstar Games-szel, a Mojanggal és a Microsofttal, és ők nem hagyták jóvá.
