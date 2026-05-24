# Wybor bohatera

## Co dodalismy

- Po kliknieciu `PLAY` gracz wybiera jedna z dwoch postaci.
- Postacie nie maja narzuconych imion.
- Po wyborze postaci gracz wpisuje wlasne imie bohatera.
- Wybrana postac dostaje inny prolog i inny styl broni.
- Cel gry zostaje ten sam: przejsc przez las, pokonac demony i znalezc sprawce.

## Postacie

- `CHLOPAK` - bazowy main character, bron: shotgun.
- `DZIEWCZYNA` - postac z kucykiem, bron: katana.

## Jak to dziala

HUD pokazuje `CharacterSelectOverlay` z dwoma przyciskami.

Po kliknieciu postaci HUD pokazuje `NameOverlay`, czyli pole tekstowe. Gracz wpisuje imie, a potem od razu przechodzi do prologu.

Nie ma juz ekranu `EDYTUJ WYGLAD`. To byla dobra proba, ale na tym etapie robila za duzo zamieszania i nie poprawiala najwazniejszej czesci gry.

## Wazna decyzja

Na razie lepiej miec dwie proste postacie, ktore dzialaja, niz cztery sciezki i duzy kreator, ktory rozprasza od grywalnosci.

Najpierw dopracowujemy ruch, walke, przeciwnikow i cel levelu. Wyglad postaci mozemy rozbudowac pozniej, kiedy podstawowa gra bedzie stabilna.

## Co mozna zmienic pozniej

- Dodac prawdziwe sprite'y dla chlopaka i dziewczyny.
- Dodac osobne animacje dla dziewczyny.
- Wrocic do kreatora wygladu, ale dopiero gdy bedzie na to czas.
- Przywrocic wiecej postaci, jezeli dwie beda juz dobrze dzialac.
