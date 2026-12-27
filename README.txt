MOJA HODOWLA — WERSJA v5 Z SYNCHRONIZACJĄ SUPABASE

CO DODAJE TA WERSJA
- Logowanie e-mail + hasło.
- Wspólna kopia danych w bazie Supabase dla kilku urządzeń.
- Automatyczny zapis do chmury po zmianie danych.
- Sprawdzanie zmian co 30 sekund i po powrocie do aplikacji.
- Zabezpieczenie przed nadpisaniem nowszych danych z drugiego urządzenia (wykrywanie konfliktu wersji).
- Nadal działa lokalny zapis i eksport kopii JSON.

WAŻNE PRZED URUCHOMIENIEM
1. Projekt i konto Supabase powinny zostać założone i zaakceptowane przez dorosłego właściciela/opiekuna gospodarstwa.
2. W Supabase utwórz projekt w planie Free.
3. Otwórz SQL Editor > New query, wklej cały plik supabase_setup.sql i kliknij Run.
4. W ustawieniach projektu znajdź Project URL oraz klucz publiczny Publishable key (albo starszy anon key).
5. W aplikacji, w sekcji „Synchronizacja między urządzeniami”, wpisz URL i klucz publiczny, a następnie kliknij „Zapisz ustawienia i połącz”.
6. Wpisz e-mail i hasło i kliknij „Utwórz konto”. Jeśli Supabase wymaga potwierdzenia e-mail, otwórz wiadomość, potwierdź adres, wróć do aplikacji i kliknij „Zaloguj”.
7. Na pierwszym urządzeniu naciśnij „Wyślij moje dane do chmury”, aby przenieść dotychczasowe wpisy.
8. Na każdym kolejnym urządzeniu wprowadź ten sam Project URL i Publishable key, zaloguj się tym samym kontem. Jeżeli urządzenie nie ma lokalnych wpisów, aplikacja pobierze dane z chmury.

AKTUALIZACJA GITHUB PAGES
- Przed aktualizacją w obecnej aplikacji kliknij Start > Eksportuj kopię danych i zachowaj plik JSON.
- Rozpakuj ZIP.
- W repozytorium GitHub wybierz Add file > Upload files.
- Wgraj do katalogu głównego: index.html, sw.js, manifest.webmanifest, README.txt, INSTRUKCJA_AKTUALIZACJI.txt oraz folder icons.
- Pliku supabase_setup.sql nie trzeba umieszczać w GitHub Pages; wykorzystaj go w Supabase SQL Editor.
- Zatwierdź Commit changes.

BEZPIECZEŃSTWO
- Do aplikacji wpisuj wyłącznie Publishable key / dawny anon key. Nigdy nie umieszczaj w niej klucza Secret lub service_role.
- Nie wysyłaj nikomu hasła do Supabase.
- RLS ogranicza dostęp do wiersza przypisanego do zalogowanego konta.
- Wszystkie urządzenia muszą używać tego samego konta e-mail.
- Nie edytuj jednocześnie tych samych wpisów na dwóch urządzeniach. Jeśli pojawi się konflikt, aplikacja wstrzyma synchronizację i pozwoli pobrać nowsze dane albo świadomie zastąpić kopię w chmurze.
- Zachowaj kopie JSON. Darmowy plan nie zapewnia automatycznych kopii zapasowych i może wstrzymać nieaktywne projekty po tygodniu; po wznowieniu dane projektu pozostają.
- Bez połączenia z internetem aplikacja nadal zapisuje lokalnie, ale nie synchronizuje zmian, dopóki internet nie wróci.
