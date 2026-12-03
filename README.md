# Edit My Life ✒️
by DragonDav30 — stipendio, agenda e appunti vocali in un'unica app.

## Pubblicazione (come DragonGym e PinguGym)

1. **Supabase** – apri il tuo progetto (va bene lo stesso di DragonGym) → *SQL Editor* → incolla `supabase.sql` → *Run*.
2. **config.js** – in *Project Settings → API* copia *Project URL* e la chiave *anon public* e incollale in `config.js`.
3. **GitHub** – crea un nuovo repository `edit-my-life` e carica tutti i file (anche la cartella `icons`).
4. **Vercel** – *Add New → Project* → scegli il repository → *Deploy* (nessuna impostazione da cambiare).
5. **Supabase → Authentication → URL Configuration** – aggiungi l'indirizzo Vercel (es. `https://edit-my-life.vercel.app`) in *Redirect URLs*, così funzionano conferma email e recupero password.
6. **iPhone** – apri il link in Safari → *Condividi* → *Aggiungi alla schermata Home*. Poi apri l'app dall'icona e in Impostazioni tocca *Attiva notifiche*.

Senza `config.js` compilato l'app funziona in **modalità demo** (dati solo sul dispositivo).

## Come calcola il piano del mese
Stipendio − spese fisse = disponibile. Il disponibile si divide così (modificabile in Impostazioni):

| Voce | Consigliato |
|---|---|
| Risparmio | 20% |
| Supermercato | 30% |
| Benzina | 15% |
| Spese varie | 20% |
| Sfizi | 15% |

Vincoli: risparmio minimo garantito (predefinito 10% dello stipendio, mai sotto il 5%), tetto sfizi facoltativo,
sforamenti coperti prima dagli sfizi, avanzo di fine mese nel risparmio.

## Notifiche: cosa sapere
- Gli avvisi arrivano quando l'app è aperta o in background da poco.
- Per avvisi **sempre garantiti** anche ad app chiusa, nel dettaglio dell'impegno usa *Aggiungi al Calendario iPhone*
  (o *Copia tutti gli impegni* nelle Impostazioni): l'evento entra nel Calendario dell'iPhone con il suo avviso.
- Le vere notifiche push da server sono il prossimo passo possibile (il `sw.js` è già pronto a riceverle).

## Appunti vocali
La trascrizione usa il riconoscimento vocale del telefono (italiano). Se il browser non lo supporta, salva l'audio.
Dall'appunto puoi creare un impegno: frasi come "domani alle 10" o "venerdì alle 15 e mezza" compilano già data e ora.
