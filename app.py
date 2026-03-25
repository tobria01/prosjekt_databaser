import datetime
import sqlite3
import uuid
import os
import sqlite3

# Register datetime adapters for sqlite3 to avoid deprecation warning
sqlite3.register_adapter(datetime.date, lambda d: d.isoformat())
sqlite3.register_adapter(datetime.datetime, lambda d: d.isoformat())

def restart_database():
        #Filsti til database
        db_path = 'db.db'
        tøm_databasen()
        
        # kjører Database.sql
        try:
            conn = sqlite3.connect(db_path)
            with open('Database.sql', 'r', encoding='utf-8') as f:
                sql_content = f.read()
            conn.executescript(sql_content)
            conn.close()
            print("Database.sql er kjørt")
        except Exception as e:
            print(f"Error i Database.sql: {e}")
            exit(1)
        
        print("Database restartet.")

def tøm_databasen():
        #Filsti til database
        db_path = 'db.db'
        
        # fjern eksisterende database hvis den finnes
        if os.path.exists(db_path):
            os.remove(db_path)
            print(f"Slettet eksisterende database: {db_path}")
        
        # lager ny database og bruker sit_trening.sql for å lage schemaet
        conn = sqlite3.connect(db_path)
        conn.execute("PRAGMA foreign_keys = ON;")
        with open('sit_trening.sql', 'r', encoding='utf-8') as f:
            schema_sql = f.read()
        conn.executescript(schema_sql)
        conn.close()
        print("sit_trening.sql er kjørt")

#Lagrer alle queries i en dictionary
Queries = {}
with open('queries.sql') as f:
    content = f.read()
    parts = content.split("--name:")
    for i in parts[1:]:
        name, sql = i.strip().split("\n", 1)
        Queries[name.strip()] = sql.strip()

def book_gruppetime(BrukerId, GruppetimeId, StartTid, SluttTid, AktivitetstypeId):
    con = sqlite3.connect("db.db")
    cur = con.cursor()
    #hente ut aktivitetsnavn
    cur.execute(Queries["hent_aktivitetsnavn"], {
        "aktivitetstype_id": AktivitetstypeId
    })
    rad = cur.fetchone()
    aktivitetsnavn = rad[0]
    #sjekker om bruker har tre prikker
    cur.execute(Queries["prikk_sjekk(utensletting)"], {"bruker_id": BrukerId})
    if (cur.fetchone()[0] >= 3):
        print("Bruker " + BrukerId + " har for mange prikker og kan derfor ikke booke gruppetime.")
    #booke en gruppetime
    else: 
        BookingId = "BK" + str(uuid.uuid4())[:3].upper()
        cur.execute(Queries["book_gruppetime"], {"booking_id": BookingId,
                                             "bruker_id": BrukerId,
                                             "gruppetime_id": GruppetimeId})
        print("Bruker " + BrukerId + " har booket " + aktivitetsnavn + "(" + StartTid + " - " + SluttTid + "). BookingId: " + BookingId)
    con.commit()
    con.close()

def hent_gruppetimer(AktivitetstypeId):
    con = sqlite3.connect("db.db")
    cur = con.cursor()
    cur.execute(Queries["hent_gruppetimer"], {"aktivitetstype_id": AktivitetstypeId})
    return cur.fetchall()

def registrer_oppmøtet(BrukerId, GruppetimeId):
    con = sqlite3.connect("db.db")
    cur = con.cursor()
    datetime_nå = datetime.datetime(2026, 3, 16, 16, 15).strftime('%Y-%m-%d %H:%M:%S')
    # datetime_nå = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    # Først registrer oppmøtet (gjelder selv for forsinket oppmøte)
    cur.execute(Queries["registrer_oppmøtet"], {"bruker_id": BrukerId,
                                                  "gruppetime_id": GruppetimeId,
                                                  "tid_møtt": datetime_nå})
    con.commit()
    if cur.rowcount != 1:
        cur.execute(Queries["hent_booking_tidmøtt"], {"bruker_id": BrukerId,
                                                      "gruppetime_id": GruppetimeId})
        r = cur.fetchone()
        if r is None:
            print("Kunne ikke registrere oppmøte for bruker " + BrukerId + ": ingen aktiv booking funnet.")
        elif r[0] is not None:
            print("Oppmøte allerede registrert for bruker " + BrukerId + ".")
        else:
            print("ERROR")
        con.close()
        return
    # Sjekk om det er for sent (etter start - 5 minutter)
    cur.execute(Queries["er_for_sendt"], {"gruppetime_id": GruppetimeId,
                                             "tid_møtt": datetime_nå})
    for_sendt = cur.fetchone()
    if for_sendt and for_sendt[0] == 1:
        PrikkId = "PR" + uuid.uuid4().hex.upper()
        cur.execute(Queries["opprett_prikk"], {"bruker_id": BrukerId,
                                               "gruppetime_id": GruppetimeId,
                                               "begrunnelse": "For sein til time.",
                                               "prikk_id": PrikkId})
        if cur.rowcount == 1:
            con.commit()
            print("Oppmøte registrert, men bruker er for sen. Prikk registrert for bruker " + BrukerId)
        else:
            print("Oppmøte registrert, brukeren er for sen, men prikk var allerede registrert fra før.")
    else:
        print("Oppmøtet er registrert og brukeren er i tide for " + BrukerId)
    con.close()

def ukeplan(Uke: int):
    con = sqlite3.connect("db.db")
    cur = con.cursor()
    starttid = datetime.date.fromisocalendar(2026, Uke, 1)
    Startdag = starttid.strftime("%Y-%m-%d")
    sluttid = datetime.date.fromisocalendar(2026, Uke, 7)
    #hente treninger fra uka
    cur.execute(Queries["hent_treninger"], {"starttid": starttid, 
                                             "sluttid": sluttid})
    plan = cur.fetchall()
    con.close()
    print("Treninger uke " + str(Uke) + " fra " + str(Startdag) + ":")
    for rad in plan:
        gruppetime_id, navn, starttid = rad
        print(gruppetime_id + "  " + starttid + "  " + navn)
    
def besøkshistorie(BrukerId):
    con = sqlite3.connect("db.db")
    cur = con.cursor()
    #finner alle bookinger det året for en bruker
    cur.execute(Queries["besøkshistorie"], {"bruker_id": BrukerId})
    plan = cur.fetchall()
    con.close()
    print("Treninger for bruker " + BrukerId + ":")
    for rad in plan:
        aktivitetsnavn, treningssenter, dato = rad
        print(aktivitetsnavn + "  " + treningssenter + "  " + dato)

def flest_fellestreninger(Måned):
    con = sqlite3.connect("db.db")
    cur = con.cursor()
    cur.execute(Queries["flest_fellestreninger"], {"måned": Måned})
    plan = cur.fetchall()
    con.close()
    print("Flest treninger for måned nummer " + Måned + ":")
    for rad in plan:
        brukerId, Navn, antallTreninger = rad
        print(brukerId + "  " + Navn + ", hun har trent " + str(antallTreninger) + " ganger")
        
def antall_fellestreninger():
    con = sqlite3.connect("db.db")
    cur = con.cursor()
    cur.execute(Queries["trent_sammen"])
    plan = cur.fetchall()
    con.close()
    print("Antall ganger brukere har trent sammen: ")
    for rad in plan:
        epost1, epost2, antallTreninger = rad
        print(epost1 + ",  " + epost2 + ",  " + str(antallTreninger))
    
    
def main():
    while True:
        print("\n--- TreningsDB ---")
        print("1. Book en time")
        print("2. Registrer oppmøte")
        print("3. Vis ukeplan")
        print("4. Personlig besøkshistorie")
        print("5. Trent mest")
        print("6. Trent sammen")
        print("7. Restart database")
        print("8. Tøm databasen")
        print("0. Avslutt")

        valg = input("Velg et alternativ: ")

        if valg == "1":
            BrukerId = input("Skriv inn BrukerId: ")
            AktivitetstypeID = input("Skriv inn AktivitetstypeId: ")
            try:
                gruppetimer = hent_gruppetimer(AktivitetstypeID)
            except Exception as e:
                print(f"Error occurred: {e}")
            print("Ledige gruppetimer for aktivitetstype " + AktivitetstypeID + ":")
            for i, rad in enumerate(gruppetimer):
                StartTid, SluttTid, TreningsenterNavn, GruppetimeId = rad
                print(str(i) + ": GruppetimeId: " + GruppetimeId + ", StartTid: " + StartTid + ", SluttTid: " + SluttTid + ", Treningssenter: " + TreningsenterNavn)
            valgt_nummer = int(input("Skriv inn radnummeret for gruppetimen du vil booke: "))
            book_gruppetime(BrukerId, AktivitetstypeID, StartTid, SluttTid, AktivitetstypeID)
        elif valg == "2":
            BrukerId = input("Skriv inn BrukerId: ")
            GruppetimeId = input("Skriv inn GruppetimeId: ")
            registrer_oppmøtet(BrukerId, GruppetimeId)
        elif valg == "3":
            uke = int(input("Skriv inn uke nummer (01-52): "))
            ukeplan(uke)
        elif valg == "4":
            BrukerId = input("Skriv inn BrukerId: ")
            besøkshistorie(BrukerId)
        elif valg == "5":
            måned = input("Skriv inn måned nummer (01-12): ")
            flest_fellestreninger(måned)
        elif valg == "6":
            antall_fellestreninger()
        elif valg == "7":
            restart_database()
        elif valg == "8":
            tøm_databasen()
        elif valg == "0":
            break
        else:
            print("Ugyldig valg!")

if __name__ == "__main__":
    main()