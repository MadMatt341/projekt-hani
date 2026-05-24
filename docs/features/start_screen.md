# Ekran startowy

## Co dodalismy

- Po wlaczeniu gry pojawia sie ekran startowy.
- Na ekranie jest tytul `THE SURVIVOR`.
- Jest tez przycisk `PLAY`, ktory trzeba kliknac myszka.
- Po kliknieciu `PLAY` pojawia sie wybor postaci: `CHLOPAK` albo `DZIEWCZYNA`.
- Po wyborze postaci gracz wpisuje wlasne imie bohatera.
- Po wpisaniu imienia pojawia sie prolog fabularny.
- Dopiero po przeczytaniu prologu gra rusza normalnie.

## Jak to dziala

HUD pokazuje `StartOverlay` i pauzuje drzewo gry przez `get_tree().paused = true`.

Sam HUD ma `process_mode = ALWAYS`, dzieki czemu przycisk nadal dziala, nawet gdy reszta gry stoi w miejscu.

Po kliknieciu `PLAY` ekran tytulowy znika, a pojawia sie `CharacterSelectOverlay`.

Po wyborze postaci pojawia sie `NameOverlay`, czyli pole do wpisania imienia.

Po wpisaniu imienia pojawia sie `PrologueOverlay` z historia wybranej postaci. Prolog uzywa imienia wpisanego przez gracza.

Po kliknieciu `DALEJ` podczas prologu tekst pokazuje sie od razu w calosci. Drugie klikniecie `DALEJ` chowa prolog, HUD pokazuje serca, proby i cel walki, a pauza zostaje wylaczona.

## Dlaczego tak

To jest prosta wersja menu. Usunelismy edytor wygladu, bo byl za duzy jak na ten etap i zabieral czas od najwazniejszej czesci gry: ruchu, walki, przeciwnikow i celu levelu.

## Co mozna zmienic pozniej

- Dodac ladniejsze tlo menu.
- Dodac przyciski `OPTIONS` albo `QUIT`.
- Dodac animacje tytulu.
- Dodac muzyke w menu.
