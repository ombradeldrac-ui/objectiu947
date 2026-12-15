# Preparar Objectiu 947 amb GitHub Pages i Supabase

## Arquitectura i permisos

- GitHub és el repositori del codi i pot publicar els fitxers estàtics amb GitHub Pages.
- Supabase proporciona inici de sessió, dades compartides i arxius adjunts. Les polítiques Row Level Security del SQL apliquen els permisos al servidor de base de dades.
- El projecte Supabase Free costa 0 €/mes dins dels límits publicats; els projectes Free poden pausar-se si passen una setmana sense activitat. Revisa els límits vigents abans d'usar-lo com a servei crític.
- La web i els adjunts són públics. El codi del navegador només utilitza la publishable key. No posis mai una `service_role` o secret key al repositori.

## Preparació de Supabase

1. Crea un projecte Supabase i selecciona una regió de la UE, per exemple Frankfurt (`eu-central-1`).
2. Al SQL Editor, executa `SUPABASE_SETUP.sql` una sola vegada.
3. A **Authentication > Users**, crea el compte de Bernat amb **Add user** i una contrasenya temporal segura. Confirma/verifica el compte des de Dashboard. No activis l'alta pública.
4. A la consulta comentada al final del SQL, substitueix `BERNAT_EMAIL` pel correu del compte. Descomenta les línies i executa-les per concedir-li l'únic rol administrador.
5. A **Connect** o **Settings > API Keys**, copia el Project URL i la publishable key (o la legacy anon key) a `config.js`.
6. A **Authentication > URL Configuration**, configura com a Site URL `https://ombradeldrac-ui.github.io/objectiu947/` i afegeix la mateixa adreça a Redirect URLs.

La `config.js` conté placeholders fins que es completa aquest procés. La publishable key és pública per disseny i RLS restringeix les operacions. Les secret keys i la legacy `service_role` key tenen permisos elevats i no s'han d'incloure mai en fitxers web.

## Pujada i publicació a GitHub

1. Extreu el ZIP.
2. Al repositori `objectiu947`, puja el contingut de la carpeta `OBJECTIU947_GITHUB_SUPABASE_V5` a l'arrel: `index.html`, `municipis.js`, `config.js`, `.nojekyll`, `leaflet.js`, `leaflet.css`, `LEAFLET-LICENSE.txt` i els fitxers de documentació/SQL.
3. Desa els canvis amb el missatge `Afegeix Objectiu 947`.
4. A **Settings > Pages**, selecciona `Deploy from a branch`, branca `main`, carpeta `/ (root)`.
5. Quan GitHub mostri la URL del web, comprova-la i confirma que coincideix amb l'adreça configurada a Supabase.

No pugis només el ZIP: GitHub no n'extreu el contingut. El projecte no conté fitxers ni dependències de Netlify.

## Còpies i comprovació

L'administrador pot baixar una còpia JSON amb dades i adjunts i restaurar-la des de l'app. Guarda'n una còpia fora de GitHub i de Supabase. Després de configurar el servei, comprova la lectura sense sessió, l'inici de sessió de Bernat, un canvi de municipi i que una sessió pública no pugui desar canvis.
