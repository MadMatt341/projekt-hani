# Skok gracza

## Co dodalismy

- Sprawdzanie klawiszy skoku w skrypcie gracza.
- Grawitacje, dzieki ktorej gracz spada w dol.
- Sile skoku, dzieki ktorej gracz najpierw leci w gore.
- Podloge w `scenes/main/Main.tscn`, zeby gracz mial gdzie wyladowac.
- Prosta animacje skoku opisana w `docs/features/player_jump_animation.md`.

## Sterowanie

- `Space`, `W` albo strzalka w gore - skok.
- `A` albo strzalka w lewo - ruch w lewo.
- `D` albo strzalka w prawo - ruch w prawo.

Skrypt sprawdza klawisze prosto w kodzie. To jest proste i dobre na poczatek nauki.

## Jak powstaje skok po skosie

Skok sam z siebie porusza gracza w gore i potem w dol.

Jesli podczas skoku trzymasz `A` albo `D`, gracz porusza sie tez w bok. Dlatego lot wyglada jak luk, a nie jak teleport prosto do gory.

## Wazne slowa

- `gravity` - grawitacja, czyli sila ciagnaca gracza w dol.
- `jump_velocity` - sila wybicia do gory.
- `air_acceleration` - jak szybko gracz moze zmieniac ruch w powietrzu.
- `is_on_floor()` - pytanie do Godota: "czy gracz stoi teraz na podlodze?"

Po dodaniu przeciwnikow skok zostal wzmocniony, zeby gra byla do przejscia, a nie gwarantowana smiercia.

## Co mozna zmienic pozniej

- Zmienic wysokosc skoku.
- Dodac ladniejsza animacje ladowania.
- Dodac platformy zamiast jednej prostej podlogi.
- Dodac coyote time, czyli maly zapas czasu na skok tuz po zejsciu z platformy.
