# Ruch gracza: lewo i prawo

## Co dodalismy

- `scenes/main/Main.tscn` - glowna scena gry.
- `scenes/player/Player.tscn` - scena gracza, czyli postac, ktora widac w grze.
- `scripts/player/player.gd` - skrypt, czyli instrukcje ruchu gracza.
- Klawisze ruchu w skrypcie gracza.

## Jak to dziala

Godot sprawdza w kazdej klatce fizyki, czy gracz wciska ruch w lewo albo w prawo.

- `A` oraz strzalka w lewo ruszaja gracza w lewo.
- `D` oraz strzalka w prawo ruszaja gracza w prawo.
- `max_speed` mowi, jaka jest najwyzsza predkosc gracza. Po dodaniu przeciwnikow ustawilismy ja wyzej, zeby dało sie uciekac.
- `world_min_x` i `world_max_x` pilnuja, zeby gracz nie uciekl poza caly level.

## Dlaczego tak

Uzywamy `CharacterBody2D`, bo to dobry typ obiektu dla postaci, ktora bedzie chodzic, skakac albo zderzac sie z innymi rzeczami.

Na razie sprawdzamy klawisze prosto w skrypcie, bo to najlatwiejsze do zrozumienia i mniej rzeczy moze sie zepsuc.

## Co mozna zmienic pozniej

- Ulepszyc skakanie, na przyklad dodac ladniejsze ladowanie.
- Dopracowac obrazek postaci.
- Dodac animacje chodzenia.
- Dodac sciany albo platformy, o ktore gracz bedzie sie zatrzymywal.
