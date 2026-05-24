# Bronie i pierwsza walka

## Co dodalismy

- Gracz moze atakowac klawiszem `J` albo lewym przyciskiem myszy.
- Przeciwnik ma teraz 3 punkty zycia, czyli trzeba trafic go 3 razy.
- Po trafieniu przeciwnik na chwile robi sie jasnoczerwony.
- Po pokonaniu 10 przeciwnikow level sie konczy.
- HUD pokazuje licznik `ZEMSTA: 0/10`.
- Po ukonczeniu celu pojawia sie ekran `LEVEL COMPLETE`.

## Style broni teraz

Aktywne sa dwie postacie:

- `CHLOPAK` - shotgun: wolniejszy atak, ale moze trafic kilka demonow blisko przed graczem.
- `DZIEWCZYNA` - katana: szybki atak z krotkiego dystansu.

W kodzie zostawilismy tez gotowe zachowanie dla sztyletow i wloczni, ale nie sa teraz wybierane w menu. Wrocimy do nich, gdy podstawowa walka bedzie juz dobrze dzialac.

Na razie bronie sa prototypem. Gra pokazuje blysk ataku, a nie gotowa piekna animacje broni. To celowe, bo najpierw sprawdzamy, czy sama walka jest fajna i grywalna.

## Dlaczego tak

Walka powinna najpierw dzialac prosto:

1. Wrog idzie do gracza.
2. Gracz naciska atak.
3. Jesli wrog jest przed graczem i w zasiegu broni, dostaje obrazenia.
4. Po 3 trafieniach wrog znika.
5. Po 10 pokonanych demonach gracz przechodzi level.

Kiedy to bedzie dobrze dzialac, mozemy dodac ladniejsze animacje, prawdziwe pociski, stamina bar i lepsze wyglady demonow.

## Co sprawdzic w Godot

- Czy `J` i lewy klik odpalaja atak.
- Czy trzeba trafic przeciwnika 3 razy.
- Czy shotgun nie jest zbyt mocny albo zbyt wolny.
- Czy katana nie ma za malego zasiegu.
- Czy licznik `ZEMSTA` rosnie po pokonaniu wroga.
- Czy po 10 wrogach pojawia sie ekran ukonczenia poziomu.
