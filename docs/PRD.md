# PRD — MVP 1.1
Cel: rekruter instaluje APK, w mniej niż 2 minuty poznaje główny przepływ, bez zakładania konta. Użytkownik może śledzić własne posiłki; aplikacja nie diagnozuje ani nie zaleca leczenia. Dane lokalne, brak reklam, płatności, społeczności, synchronizacji, skanera kodów i planów dietetycznych w MVP. Android pierwszy; iOS kompatybilny kod, dystrybucja później. Internet wymagany tylko dla żywej analizy.

| ID | Funkcja | Kryterium akceptacji |
|---|---|---|
| F01 | Onboarding | Wybór PL/EN, ręczny cel kcal i opcjonalne cele B/T/W oraz wody; walidacja dodatnich wartości, możliwość pominięcia i zmiany w ustawieniach; bez automatycznych zaleceń dietetycznych. |
| F02 | Dashboard | Wybrany dzień, suma kcal/B/T/W, cel i pozostałe kcal (także ujemne), posiłki, woda; aktualizacja po zapisie/edycji/usunięciu. |
| F03 | Aparat | Zgoda na aparat w kontekście, podgląd, ponów/anuluj; odmowa prowadzi do galerii lub ręcznego wpisu. |
| F04 | Galeria | Systemowy picker, podgląd, obsługa anulowania i niepoprawnego pliku. |
| F05 | AI | Po zgodzie na wysłanie zdjęcia realny wynik Gemini, lista składników; loading, timeout, brak jedzenia, limit, offline i błąd mają osobne komunikaty. |
| F06 | Gramatura | Każdy składnik ma szacunek w gramach lub brak wartości do uzupełnienia; komunikat o niepewności. |
| F07 | Edycja | Zmień nazwę, produkt, gramy, dodaj/usuń składnik; przelicz wynik natychmiast. |
| F08 | Kalorie i makro | Obliczenia z wartości na 100 g, nie z wymyślonych danych AI; brak dopasowania wymaga ręcznego wyboru lub wpisu. |
| F09 | Ręczny posiłek | Wyszukaj lokalny produkt lub wpisz własny z wartościami na 100 g; zapisz bez internetu. |
| F10 | Dziennik | Wybór daty, kategorie śniadanie/obiad/kolacja/przekąska, edycja i usuwanie z potwierdzeniem; trwałość po restarcie. |
| F11 | Statystyki | Ostatnie 7/30 dni, wykres kcal i makro, średnie z dni z wpisami, brak wpisu odróżniony od zera; trend wagi i wody. |
| F12 | Masa ciała | Dodaj/edytuj/usuń pomiar kg z datą, wykres, brak danych nie jest zerem. |
| F13 | Nawodnienie | Dodaj porcję ml, szybkie 150/250/500 ml, cofnięcie/usunięcie, dzienny cel. |
| F14 | Motyw | Systemowy/jasny/ciemny, zapis wyboru. |
| F15 | Lokalizacja | Wszystkie teksty UI PL/EN, lokalne daty i liczby, zmiana bez restartu. |
| F16 | Demo offline | Jawnie oznaczone przykładowe zdjęcia i wyniki, pełny przepływ edycji i zapisu; brak udawania analizy dowolnego zdjęcia. |

## Przepływy
Pierwsze uruchomienie → onboarding lub pomiń → dashboard. Dodaj → aparat/galeria/ręcznie/demo → podgląd → zgoda na wysłanie (tylko AI) → analiza → dopasowanie produktów → edycja → zapis → dashboard. Dziennik → szczegóły → edycja/usunięcie. Ustawienia → cele, język, motyw, prywatność, usuń wszystkie lokalne dane z potwierdzeniem.
## Wymagania jakościowe
Brak blokowania UI, anulowanie oczekiwania, brak podwójnego zapisu, zachowanie szkicu w obrębie sesji po błędzie. Cel wydajności: lokalny dashboard <1 s na urządzeniu testowym, AI timeout 30 s (cele do pomiaru, nie gwarancje). Brak ukrytego ruchu sieciowego w demo. Nie zapisuj zdjęcia domyślnie. Użytkownik widzi źródło wartości i informację o szacunku.
