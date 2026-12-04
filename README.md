# Internship-4-StreamingDB
Baza podataka za aplikaciju koja omogućuje upravljanje streaming platformom, njezinim naslovima, glumcima, pretplatama i korisnicima

## Pokretanje
1. Instalirajte PostgreSQL
2. Napravite novu bazu podataka
3. Napravite sve tablice: `psql -U ime_korisnika -d Internship-4-StreamingDB -f init.sql`
4. Ubacite testne podatke za sve tablice: `psql -U ime_korisnika -d Internship-4-StreamingDB -f seed/ime_tablice.sql`
