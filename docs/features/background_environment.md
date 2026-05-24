# Tlo lasu i trawa

## Co dodalismy

- `assets/environment/moonlit_forest_level_background.png` - ciemne, oryginalne tlo nocnego lasu z klimatem japonskiej przygody.
- `assets/environment/moonlit_forest_level_background_source.png` - oryginal wygenerowanego tla przed dopasowaniem rozmiaru.
- `scenes/main/Main.tscn` pokazuje kilka kopii tla, zeby level byl dluzszy.
- Kopie tla lekko nachodza na siebie, zeby nie bylo dziury miedzy obrazkami.
- Niewidzialna podloge w `scenes/main/Main.tscn`, zeby gracz nadal mogl stac i ladowac po skoku.
- Podloga jest ustawiona na wysokosci trawy z obrazka, zeby gracz stal na trawie, a nie w ziemi.

## Dlaczego tak

Bazowy obrazek tla jest osobnym assetem, zeby projekt byl latwiejszy do ogarniecia.

Gracz, podloga i tlo to rozne czesci gry. Jesli wszystko byloby w jednym miejscu, szybko zrobilby sie balagan.

## Jak to dziala

Bazowe tlo jest jednym szerokim obrazkiem. Dzieki temu pojedynczy segment nie ma widocznych szwow, gdzie drzewo nagle urywa sie i zaczyna od nowa.

W dluzszej wersji levelu ten segment jest skopiowany trzy razy. Co druga kopia jest odbita jak w lustrze, zeby laczenia wygladaly mniej sztucznie.

Podloga do kolizji jest osobna i niewidzialna. To znaczy, ze obrazek daje wyglad, a `StaticBody2D` mowi grze, gdzie gracz moze stac.

Woda jest czescia tla, a nie przeszkoda na ziemi.

Tlo jest oryginalne. Ma klimat ciemnego anime-przygodowego lasu, ale nie kopiuje konkretnej serii, postaci ani symboli.

## Co mozna zmienic pozniej

- Dodac delikatny ruch trawy albo lisci.
- Dodac osobne obrazki dla pierwszego planu, na przyklad krzaczki przed graczem.
- Dodac kolejne rozne segmenty lasu, zeby level byl dluzszy bez powtarzania tego samego obrazka.
