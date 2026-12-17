# Dane lokalne (Drift)
Wszystkie ID UUID text, timestamps UTC ISO lub jednolity epoch, local_day YYYY-MM-DD. FK włączone. Wartości liczbowe skończone i nieujemne, gramy >0; jednostki kanoniczne g, ml, kg, kcal. Wartości odżywcze REAL, zaokrąglanie tylko UI. Migracje wersjonowane.
| Tabela | Pola |
|---|---|
| settings | singleton id, locale, theme, onboarding_done, kcal_goal nullable, protein_goal_g nullable, fat_goal_g nullable, carbs_goal_g nullable, water_goal_ml nullable |
| meals | id, title, category enum, eaten_at_utc, local_day, source manual/ai/demo, created_at, updated_at |
| meal_items | id, meal_id FK cascade, name, grams, kcal_100g, protein_100g, fat_100g, carbs_100g, food_id nullable, nutrition_source, position |
| foods | id, name_pl, name_en, kcal_100g, protein_100g, fat_100g, carbs_100g, source, external_id nullable, provenance, updated_at |
| weight_entries | id, measured_at_utc, local_day, kg |
| water_entries | id, consumed_at_utc, local_day, ml |
Indeksy meals(local_day), meal_items(meal_id), weight_entries(local_day), water_entries(local_day), foods(name_en), foods(name_pl). Snapshot wartości na 100 g w meal_items zachowuje historię przy zmianie katalogu. Zapis/edycja posiłku i składników w transakcji; usunięcie cascade. Sumy obliczane z pozycji: nutrient = grams / 100 × nutrient_100g. Kcal z bazy, nie wymuszaj zgodności z 4/4/9. Brak wartości nie jest zerem; nie zapisuj niekompletnej pozycji bez uzupełnienia. UI 0 miejsc kcal, 1 miejsce makro. Średnie statystyk z dni z wpisami; 7/30 dni kalendarzowych włącznie z dziś. Seed: wersjonowany, dołączony do aplikacji katalog (bez API w runtime), mały zweryfikowany katalog podstawowych produktów, z ID FDC i źródłem; bez kopiowania cudzej bazy. Usuń wszystkie dane w transakcji i usuń ewentualne pliki tymczasowe. Test migracji i ponownego uruchomienia.
