# Kamera i szerszy level

## Co dodalismy

- Level jest teraz szerszy niz jeden ekran.
- `Camera2D` jest dzieckiem gracza, wiec kamera podaza za postacia.
- Tlo jest skopiowane trzy razy, a srodkowa kopia jest odbita w lustrze, zeby level byl dluzszy.
- Nad tlem dodalismy ciemna warstwe, zeby przy skoku kamera nie pokazywala pustki.

## Jak to dziala

Wczesniej gracz byl ograniczony szerokoscia ekranu. Teraz skrypt gracza uzywa `world_min_x` i `world_max_x`, czyli granic calego levelu.

Kamera ma limity:

- lewa granica levelu,
- prawa granica levelu,
- gorna granica, zeby przy skoku bylo widac troche nieba,
- dolna granica, zeby kamera nie zjezdzala za nisko.

## Dlaczego tak

To jest pierwsza dluzsza wersja kamery i poziomu. Dzieki niej mozemy testowac chodzenie w prawo przez wiekszy kawalek mapy.

## Co mozna zmienic pozniej

- Zrobic prawdziwe sekcje levelu, na przyklad las, jezioro i pagorki.
- Dodac kolejne rozne segmenty tla, zeby mozna bylo dluzej isc w prawo.
- Dodac parallax, czyli tlo poruszajace sie wolniej niz gracz.
- Dodac platformy nad ziemia.
- Dodac koniec levelu albo cel do dojscia.
