# Protocol: Burnout - FFB Wheel Control 0.6

Menu: F9 lub RB/R1 + strzałka w dół na padzie. Angielski interfejs BIOS:
czarne tło, czerwony tekst. Enter/A rozwija grupę, Esc/B wraca.

Instalacja: zamknij grę i Vodkę, wypakuj paczkę i uruchom Install.cmd.
Domyślny folder: E:\vodka-win64. Instalator tworzy kopię DLL i pełnego INI.
Aktualizacja zachowuje przypisania, kalibrację i dotychczasowe siły.
Przywracanie: Rollback.ps1 -BackupDir "FOLDER KOPII".

Nowa instalacja: urządzenia i przyciski są nieprzypisane, sterowanie/FFB wyłączone.
Menu konfiguracji pojawia się samo. Przypisz Steering, Throttle, Brake oraz inne
używane osie (każda ma Invert), wybierz tryb w Transmission i przypisz jego biegi,
łopatki albo kontakty P/R/D. Następnie Controls & devices > Enable configured
controls: On. Opcjonalne przyciski przypisz samodzielnie w odpowiednich grupach.
Urządzenia DirectInput mogą być mieszane; każda funkcja pamięta własne urządzenie.

Force feedback pokazuje tylko siłę, poziom oporu Soft/Medium/Hard/Max i Road &
suspension feel: Comfort, Touring, Balanced, Sport, Raw. Touring jest domyślny na
nowej instalacji. Poziomy regulują siłę i wygładzanie nierówności na kierownicy,
nie zmieniają fizyki zawieszenia auta. Szczegóły są w zwiniętych Advanced.
Ręczne strojenie efektów drogi wybiera Custom. Reset dotyczy tylko danej zakładki.

Wsparcie FBX: https://buymeacoffee.com/fbxx
GPL-3.0-or-later; autorzy bazowych projektów: kipavy i maruyamajin.

Smooth manual launch łagodzi załączenie sprzęgła na 1/R przy małej prędkości.
Szyby: osobne polecenia otwarcia/zamknięcia bocznych szyb. Przycisk silnika
korzysta z odczytu rzeczywistego stanu; gaz odpala PRND na N/P, chyba że
Engine start: button only jest On. Poprawki wymagają próby w grze.
