Twitter Sentiment Analysis of Automotive Brands
Ez a projekt a Corvinus Egyetem – Többváltozós adatelemzés kurzusára készült beadandó feladat. A kutatás célja különböző autómárkák (Toyota, Volkswagen, Ford, Nissan, BMW) Twitteren megjelenő megítélésének elemzése szövegbányászati eszközökkel.

📌 Projekt leírása
A program az aktuális tweetek letöltése után szövegtisztítást végez, majd érzelemfelmérést (Sentiment Analysis) alkalmaz a bejegyzésekre. Az elemzés összehasonlítja a márkák pozitív, negatív és semleges említéseinek arányát.

🛠 Alkalmazott eszközök
Nyelv: R

Főbb csomagok:

twitteR & rtweet: Adatgyűjtés a Twitter API-n keresztül.

tm & SnowballC: Szövegbányászat és tisztítás.

syuzhet: Érzelem-analízis (NRC érzelemskála és általános sentiment).

tidyverse & plyr: Adatmanipuláció.

openxlsx: Eredmények exportálása Excel formátumba.

🚀 Az elemzés folyamata
Autentifikáció: Csatlakozás a Twitter API-hoz (fejlesztői regisztráció szükséges).

Adatgyűjtés: 1500-1500 friss bejegyzés letöltése a hivatalos márkaoldalakról.

Szövegtisztítás: URL-ek, hashtagek, @-említések és felesleges karakterek eltávolítása Regex segítségével.

Sentiment Analysis:

Bejegyzések besorolása: Positive / Neutral / Negative.

Részletesebb elemzés a get_nrc_sentiment függvénnyel (8 alapvető érzelem mentén).

Exportálás: Az eredmények rendszerezett mentése egy többfüles Excel munkafüzetbe.

📊 Főbb Eredmények
Az elemzés során jelentős különbségek mutatkoztak a márkák között:

Minta mérete: A Toyota (1381 tweet) és a Ford (1084) nagyobb aktivitást mutatott, mint a Volkswagen (366).

Pozitív említések: A Ford végzett az élen 82%-os pozitív aránnyal.

Semleges említések: A Volkswagen esetében kiugróan magas (40%) a semleges bejegyzések aránya.

Negatív említések: Mindhárom márka esetében alacsony maradt (7-8%).

Visuals: Ha készítettél a beadandóhoz grafikont (pl. egy barchartot a pozitív/negatív arányokról), azt képként illeszd be a README-be, mert az adatelemzős projekteknél a vizualizáció nagyon sokat dob az összképen.

Szeretnéd, hogy készítsek egy .gitignore fájlt is, amivel elrejtheted az ideiglenes fájlokat a feltöltésnél?
