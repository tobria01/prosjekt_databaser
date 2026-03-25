# Database Prosjektet Del 2 
GruppeNr: 275 - Tobias Rian, Jacob Weldingh Korterud, Maan Ackerman 

## Endringer fra Del 1 

- Vi endret primærnøkkelen til Treningsenter fra (TreningsenterNavn, Ukedag) til  (Treningsenternavn, Ukedag, BemannetFra). Årsaken til dette var for å kunne ha flere bemanninger på en dag siden treningssentrene har bemanning på formiddagen og på ettermiddagen med en pause midt på dagen. Denne endringen gjør også at vi må anta at to bemanninger på samme dag ikke kan starte på samme tidspunkt. Under denne antagelsen, opprettholdes BCNF for begge tabeller. 

- For å implementere kravet vårt om at bemanningstid må ligge innenfor åpningstid har vi implementert TRIGGERS for både INSERT og UPDATE på “Bemanning” som sjekker at det nye verdien “NEW” ligger innenfor en eksisterende åpningstid for treningssenteret.

## Hvordan gjenskape brukstilfeller
- For å teste databasen vår kjører man `app.py` i terminalen (helst med python3). Velg alternativ `8` hvis dere vil bygge en tom database med vårt schema. Velg alternativ `7` for å fylle det med Database.sql filen vår. Vi bruker `brukerId` og `aktivitetstypeId` for å identifisere hvilke økter man vil booke siden dette er primary keysene våre.
2. For å gjenskape svaret fra oppgave 2 må man velge alternativ `1` og skrive `"B001"` (Johnny Hansen) -> `"A004"` (Spin60), og til slutt velge tid nr. `1`.
3. For å gjenskape velg `2` og skriv `"B001"` -> `"G002"`. Hvis du vil teste prikkregistrering er det bare å unccommente linje 90 i [app.py](-/app.py) og restarte databasen. Så kan du gjøre samme stegene igjen, men nå er det for sent oppmøte.
4. For å gjenskape velg `3` og skriv `12`.
5. For å gjenskape svaret må man velge alternativ `4` og skrive `"B001"`.
6. Svartelisting håndteres av `book_gruppetime` funksjonen vår. For hver gang man melde seg på sjekker den om du har tre prikker som er under 30 dager gamle og blokkerer påmeldingen hendholdsvis. Derfor har vi ikke en typisk `svarteliste`. Hvis du vil teste `svarteliste` funksjonaliteten i programmet er det bare å uncommente linje 148 i [Database.sql](./Database.sql) og RESTART DATABASEN. Deretter gjør `punkt 2` på nytt.
7. For å gjenskape velg `5` og skriv `03`.
8. Man kan teste SQL queriet vårt ved å velge `6`. Vi valgte å anta at hvis man har vært på samme gruppetime har man trent sammen, og at dette svarer på spørsmålet.

## KI-Deklarasjon
### Del 1 

KI ble ikke brukt til direkte utvikling av ER-diagrammet, relasjonsskjemaet eller vurdering av 
normalform til databasen. KI ble derimot benyttet som et støtteverktøy og sparringspartner i tilfeller hvor gruppen opplevde usikkerhet eller tvetydighet i oppgaveteksten. Dette gjaldt særlig diskusjoner rundt hvorvidt enkelte entiteter burde modelleres som sterke eller svake, samt som avklaring knyttet til tolkning av krav og modellvalg. Videre ble det også brukt for å utforske alternative perspektiver og til å bekrefte eller utfordre gruppens egne antagelser. KI ble i større grad brukt i arbeidet med oppgave d), hovedsakelig for å oppnå bedre forståelse av hva spørsmålene etterspurte. Det ble også brukt til å forbedre setningsoppbygging og mer konsise formuleringer. KI-forslag ble ikke kopiert direkte, men brukt som støtte for refleksjon og videre arbeid.

### Del 2 
KI ble ikke brukt i utvikling av direkte SQL-spørringer eller Pythonkoden. Det ble derimot brukt til debugging. Det er et praktisk verktøy til å finne årsaket når koden ikke kjører, feiler eller bare gir feil resultat.

### Erfaring med bruk av KI 
Erfaring med bruk av KI i prosjektet har vært at det fungerer godt som et støtteverktøy for å strukturere arbeid, avklare forståelse av oppgaveteksten og utforskning av ulike løsningsstrategier. KI har særlig vært nyttig til forstå hva oppgaven spør om og hjulpet til med debugging.

Samtidig erfarte vi at forslag fra KI ofte måtte vurderes kritisk og tilpasses prosjektets krav. KI-genererte forslag som ikke alltid var direkte anvendbare, og det var nødvendig å bruke egen faglig forståelse for å validere forslagene KI kom med. KI egnet seg best som opplagsverk og ikke som erstatning for selvstendig problemløsning. 
