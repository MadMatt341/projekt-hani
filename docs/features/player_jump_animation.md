# Animacja skoku

## Co dodalismy

- `assets/player/player_jump_sheet_chromakey.png` - arkusz z 2 pozami skoku.
- `assets/player/jump/player_jump_up.png` - poza, gdy postac leci w gore.
- `assets/player/jump/player_jump_fall.png` - poza, gdy postac spada.
- Skrypt wybiera odpowiedni obrazek w powietrzu.

## Jak to dziala

Godot ma wartosc `velocity.y`, czyli predkosc pionowa.

- Gdy `velocity.y` jest mniejsze od `0`, postac leci w gore.
- Gdy `velocity.y` jest wieksze od `0`, postac spada.

Dzieki temu postac nie wyglada juz jakby stala prosto podczas skoku.

## Dlaczego tylko 2 klatki

Na poczatek 2 klatki sa wystarczajace, zeby skok wygladal naturalniej: jedna poza do wybicia, druga do spadania.

Pozniej mozemy dodac wiecej klatek, na przyklad przygotowanie do skoku i ladowanie.

## Co mozna zmienic pozniej

- Dodac animacje przygotowania do skoku.
- Dodac animacje ladowania.
- Poprawic klatki, jesli postac bedzie za duza albo dziwnie przesunieta.
