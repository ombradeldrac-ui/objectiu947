# Objectiu 947 — GitHub Pages + Supabase

Web estàtica amb el mapa dels 947 municipis i rols administrador/consulta. GitHub Pages publica la web; Supabase ofereix l'inici de sessió, les dades compartides i l'emmagatzematge d'adjunts.

- Mapa de Catalunya amb cercador, filtres i estats pendent / visitat / en curs.
- Vista pública i edició només per als comptes autoritzats per RLS a Supabase.
- Dades compartides: mapa, biografia, objectius, recursos i referències.
- Adjunts públics de fins a 4 MB per fitxer.
- Còpia i restauració JSON amb dades i adjunts.
- Control de concurrència per evitar que una edició antiga sobreescrigui una de més recent.

Segueix `SETUP_GITHUB_SUPABASE.md`, executa `SUPABASE_SETUP.sql` i omple `config.js` amb el Project URL i la publishable key. No hi posis mai una `service_role` key ni una secret key.

El pla gratuït actual de Supabase és de 0 €/mes dins dels límits publicats; els projectes Free poden pausar-se després d'una setmana sense activitat. Consulta [els límits i condicions actuals](https://supabase.com/pricing) abans de dependre'n per a ús crític.

El web i els adjunts es consideren públics. No hi ha seguiment GPS. La informació sobre Parkinson és divulgativa i no substitueix assessorament mèdic.
