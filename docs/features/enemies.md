# Przeciwnicy placeholder

## Co dodalismy

- `scenes/enemies/Enemy.tscn` - ciemny demon-placeholder jako pierwszy przeciwnik.
- `scripts/enemies/enemy.gd` - enemy idzie w strone gracza.
- `scripts/enemies/enemy_spawner.gd` - spawnuje przeciwnikow przy krawedziach widoku.
- `scenes/ui/HUD.tscn` - pokazuje zycie gracza.

## Jak to dziala

Spawner co kilka sekund sprawdza, czy moze stworzyc nowego przeciwnika.

Przeciwnik pojawia sie po lewej albo prawej stronie kamery i idzie do gracza. Jesli dotknie gracza, zabiera 1 serce i znika.

Gracz moze tez uderzyc przeciwnika. Przeciwnik ma 3 punkty zycia, wiec po 3 trafieniach znika i licznik celu idzie w gore.

Na start przeciwnicy sa celowo duzo wolniejsi od gracza, pojawiaja sie dalej od kamery i moze byc ich maksymalnie 2 naraz. To jest wazne, bo pierwsza wersja ma byc grywalna, a nie niemozliwa.

## Dlaczego tak

To jest test grywalnosci. Jeszcze nie robimy finalnego demona, bo najpierw trzeba sprawdzic, czy sam system pojawiania sie, gonienia gracza i walki dziala.

## Co mozna zmienic pozniej

- Dodac wyglad pseudo-demona.
- Dodac animacje ataku.
- Dodac fale przeciwnikow.
- Dodac stamina bar.
