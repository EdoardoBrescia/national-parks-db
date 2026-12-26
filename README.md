# National Parks Database (`national_parks_db`)

Database design and implementation project submitted as the final assignment for the *Basi di dati* (Databases) course (2024/25) at the University of Turin, awarded a 30/30 grade. The system models Italian protected areas, visitor centers, accommodations, hiking itineraries, guided tours, bookings, schedules, and attendance logs.

> [!note] 
The full report and LaTeX source files are currently available in Italian (`docs/it/`). An English translation (`docs/en/`) is in progress and will be added shortly.
**You can read the project relation [here](docs/it/output/relazione.pdf)**.

## AI Usage & Authorship Disclosure

To keep authorship transparent:
* **Conceptual & logical design (AI-free):** Problem framing, glossary, homogeneous requirements, E-R modeling, business rules, volume and operation tables, redundancy/trade-off analysis, generalization elimination, primary-key selection, and relational schema mapping were authored without AI assistance.
* **SQL implementation (AI-assisted):** DDL definitions, seed DML scripts, update/delete examples, and the PL/pgSQL trigger were drafted with AI assistance and subsequently reviewed against the schema.

## Architecture & Report Overview

The project follows a classic three-phase relational engineering workflow documented across modular LaTeX sources (`0main.tex` and chapter files):

* **Conceptual Design:** Initial requirements, terminology glossary, revised requirements, main E-R diagram, and business rules covering protected areas (aligned with MASE classification and CETS), blogs, visitor centers, accommodations, itineraries, guides, tours, and reservations.
* **Logical Design:** Volume and operation frequency tables, E-R restructuring (including a quantitative time/space trade-off analysis for denormalized `ValutazioneMedia` on itineraries), generalization flattening (`Persona`, `Prenotazione`, `Periodo`, `BloccoOrario`), surrogate key choices, and relational schema.
* **Implementation:** PostgreSQL-oriented DDL (`SERIAL`, `CHECK` constraints, foreign keys), sample DML population scripts, CRUD/maintenance queries, and a `PL/pgSQL` trigger (`trigger_update_valutazione_media`) maintaining itinerary average ratings on `INSERT`, `UPDATE`, and `DELETE`.
