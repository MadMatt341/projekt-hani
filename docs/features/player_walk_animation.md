# Animacja chodzenia

## Co dodalismy

- Arkusz `assets/player/player_walk_sheet_chromakey.png` z 4 pozami chodzenia.
- Osobne klatki w folderze `assets/player/walk/`.
- Skrypt zmienia obrazki postaci podczas chodzenia, dzieki czemu ruszaja sie rece i nogi.
- Gdy gracz stoi albo jest w powietrzu, postac wraca do obrazka stania.

## Jak to dziala

Animacja jest zrobiona z kilku obrazkow. To troche jak kartki w notesie: kazda klatka pokazuje postac w innej pozie, a szybkie przelaczanie klatek daje wrazenie ruchu.

- `player_walk_01.png` - pierwsza poza chodzenia.
- `player_walk_02.png` - druga poza chodzenia.
- `player_walk_03.png` - trzecia poza chodzenia.
- `player_walk_04.png` - czwarta poza chodzenia.
- `walk_frame_time` mowi, jak dlugo widac jedna klatke.

## Dlaczego tak

To jest bardziej prawdziwa animacja niz poprzednie kiwanie obrazkiem, bo zmienia sie ulozenie rak i nog.

Moze jeszcze nie byc idealna, bo klatki byly wygenerowane jako pierwsza wersja robocza. Jesli cos bedzie wygladac dziwnie, najlepiej poprawiac pojedyncze klatki.

## Co mozna zmienic pozniej

- Dodac animacje stania.
- Dodac animacje skoku i ladowania.
- Dopasowac tempo animacji do predkosci biegu.
