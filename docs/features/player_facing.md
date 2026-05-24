# Obracanie postaci

## Co dodalismy

- Postac patrzy w lewo, gdy gracz idzie w lewo.
- Postac patrzy w prawo, gdy gracz idzie w prawo.
- Gdy gracz stoi w miejscu, postac zostaje zwrocona w ostatnia strone ruchu.

## Jak to dziala

W `scripts/player/player.gd` skrypt sprawdza kierunek ruchu.

- Jesli kierunek jest mniejszy od `0`, gracz idzie w lewo.
- Jesli kierunek jest wiekszy od `0`, gracz idzie w prawo.
- `character.flip_h` odwraca obrazek postaci poziomo, czyli jak w lustrze.

## Dlaczego najpierw to

Animacja chodzenia bedzie osobnym krokiem. Obracanie jest prostsze i od razu sprawia, ze postac lepiej pasuje do ruchu.

## Co mozna zmienic pozniej

- Dodac animacje chodzenia.
- Dodac animacje skoku.
- Dodac osobna animacje stania w miejscu.
