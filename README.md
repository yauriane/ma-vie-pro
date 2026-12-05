# Ma vie pro 2.0 — version 0.1

Application personnelle : **Aujourd'hui** (énergie, blocs, bilan rapide, réévaluation des tâches non terminées), **Démarches** (échéances), **Réglages** (synchronisation, export/import).
Aucune installation, aucune compilation : ce sont de simples fichiers.

## 1. La mettre en ligne (gratuit, ~10 minutes)
1. Crée un compte sur github.com, puis **New repository** → nom `ma-vie-pro` → **Private** → Create.
2. Clique **uploading an existing file**, glisse tous les fichiers de ce dossier, puis **Commit changes**.
3. **Settings → Pages** → Source : *Deploy from a branch* → branche `main`, dossier `/ (root)` → Save.
   (Un dépôt privé peut demander une offre payante pour Pages : dans ce cas choisis **Public**, ou utilise Cloudflare Pages, gratuit, branché sur ton dépôt.)
4. Au bout d'une minute, ton adresse apparaît en haut de la page Pages. Ouvre-la : l'application fonctionne déjà, sur cet appareil.
5. Sur téléphone : ouvre l'adresse, puis menu du navigateur → **Ajouter à l'écran d'accueil**.

> Si le dépôt est public, n'y mets que ces fichiers : tes données, elles, ne sont jamais dans le code.

## 2. Activer la synchronisation téléphone ↔ PC
1. Crée un compte sur supabase.com → **New project** (région *Europe*, ex. Frankfurt), note le mot de passe de la base.
2. **SQL Editor → New query** : colle le contenu de `supabase.sql` → **Run**.
3. **Project Settings → API** : copie *Project URL* et la clé *anon public*.
4. Dans GitHub, ouvre `config.js` → crayon ✏️ → colle les deux valeurs entre les guillemets → Commit.
5. **Authentication → URL Configuration** : mets l'adresse de ton application dans *Site URL*.
6. Dans l'application : **Réglages** → crée ton compte, puis connecte-toi sur chaque appareil.

**Chiffrement.** Dans Réglages, choisis une phrase secrète (la même sur chaque appareil). Tout (profil, finances, démarches, bilans) est chiffré dans ton navigateur avant l'envoi : Supabase ne voit que des données illisibles. Phrase oubliée = données du cloud perdues, d'où l'export JSON régulier. Le fichier `supabase.sql` ne change pas.

**Profil.** Onglet Profil → importe `Profil_professionnel_Auriane_Burgeon_v1_0.json`.

La clé « anon » est faite pour être publique : la sécurité repose sur la règle d'accès (RLS) du fichier SQL, qui limite chaque ligne à son propriétaire.
À revérifier avant usage : les limites actuelles de l'offre gratuite Supabase, notamment la mise en pause des projets inactifs.

## Bon à savoir
- Ne note aucun détail médical dans l'application ; les démarches pré-remplies sont neutres.
- Exporte une copie JSON de temps en temps (Réglages).
- Prochaines versions : bilan hebdomadaire, profil, métiers, projets, finances.
