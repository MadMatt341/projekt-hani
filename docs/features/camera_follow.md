# Kamera podazajaca za graczem

## Co dodalismy

- `Camera2D` w `scenes/player/Player.tscn`.
- Kamera jest dzieckiem gracza, wiec jedzie razem z nim.
- Kamera ma limity, zeby nie wyjezdzala poza level.
- Gracz moze teraz isc dalej niz jeden ekran.
- Level ma kilka kopii tla, wiec mozna dluzej isc w prawo.

## Jak to dziala

W Godocie kamera decyduje, co widzimy na ekranie.

Jesli kamera jest przy graczu, to ekran podaza za graczem. Dlatego kiedy idziesz w prawo, swiat wyglada tak, jakby przesuwal sie w lewo.

## Co testujemy

- Czy kamera rusza za postacia w lewo i w prawo.
- Czy przy skoku kamera pokazuje troche nieba.
- Czy kamera nie wyjezdza za koniec levelu.

## Co zrobimy pozniej

- Dopracujemy tlo levelu, na przyklad jezioro albo kolejne czesci lasu.
- Dopiero potem dodamy przeciwnikow.
