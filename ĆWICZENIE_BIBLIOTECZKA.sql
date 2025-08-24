# 1. Stwórz bazę danych
CREATE DATABASE NOWA_BAZA_DANYCH
# 2. Stwórz tabelę nazwaną Biblioteczka z trzema kolumnami:
CREATE TABLE BIBLIOTECZKA (
ID INTEGER,
TITLE TEXT,
DATA_ZAKUPU DATE
);
# 3. Dodaj książkę o Twoim ulubionym tytule do Biblioteczki wraz z pozostałymi danymi.
INSERT INTO BIBLIOTECZKA (ID,TITLE, DATA_ZAKUPU) VALUES (1,"HOBBIT", '19-11-2022')
# 4. Sprawdź, czy książka została dodana do bazy danych poprzez jej wyświetlenie.
SELECT ID, TITLE, DATA_ZAKUPU
FROM BIBLIOTECZKA
# 5. Dodaj kolejne dwie ulubione książki do Biblioteczki wraz z identyfikatorem (wg. kolejności którą najbardziej lubisz) i pozostałymi danymi.
INSERT INTO BIBLIOTECZKA VALUES (2, "WIEDZMIN", '2021-12-20'), (3, "METRO 2033", '2020-01-21');
# 6. Zmień ulubioną książkę na książkę, która najmniej Ci się podoba.
UPDATE BIBLIOTECZKA
SET TITLE="HARRY POTTER", DATA_ZAKUPU='2019-02-22'
WHERE ID=1;
# 7. Dodaj nową kolumnę o nazwie Autor.
ALTER TABLE BIBLIOTECZKA 
ADD COLUMN AUTHOR TEXT;
# 8. Uzupełnij kolumnę Autor danymi dla każdego rekordu.
UPDATE BIBLIOTECZKA
SET AUTHOR="J.K. Rowling"
WHERE ID=1;

UPDATE BIBLIOTECZKA
SET AUTHOR="Andrzej Sapkowski"
WHERE ID=2;

UPDATE BIBLIOTECZKA
SET AUTHOR="Dmitrij Głuchowski"
WHERE ID=3;
# 9. Usuń pozycje z ulubionymi książkami.
DELETE FROM BIBLIOTECZKA
WHERE ID>1;
# 10. Wyświetl dane autora dla pozycji, która została w bazie
SELECT AUTHOR
FROM BIBLIOTECZKA;
