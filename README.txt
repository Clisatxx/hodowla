MOJA HODOWLA — PAKIET STARTOWY

To jest prototyp aplikacji webowej/PWA, przygotowany jako wspólna baza interfejsu
dla iPhone (Safari) i Androida (Chrome).

Zawiera:
- ewidencję loch, kojców, kryć i miotów,
- obliczanie orientacyjnego terminu porodu (114 dni),
- lokalny zapis danych w przeglądarce,
- eksport i import kopii JSON,
- pliki manifestu i service workera do instalacji jako PWA oraz cache offline.

WAŻNE OGRANICZENIA TEJ WERSJI:
- Synchronizacja między telefonami i zaproszenia kodem NIE SĄ JESZCZE WDROŻONE.
- Dane są lokalne dla danej przeglądarki/urządzenia.
- PWA wymaga wdrożenia na stronie HTTPS, aby można ją było dodać do ekranu
  głównego i uruchamiać offline przez service worker.
- Przed użyciem produkcyjnym potrzebne są testy, konfiguracja bezpiecznego
  serwera synchronizacji, uwierzytelnianie kodem zaproszenia i mechanizm
  rozwiązywania konfliktów edycji.

Instalacja po wdrożeniu HTTPS:
iPhone: otwórz stronę w Safari -> Udostępnij -> Dodaj do ekranu początkowego.
Android: otwórz stronę w Chrome -> menu -> Zainstaluj aplikację / Dodaj do ekranu.

Nie przechowuj jedynej kopii danych w prototypie. Regularnie eksportuj kopię JSON.
