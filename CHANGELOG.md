# Changelog
All notable changes to this project will be documented in this file.

## [5.0.0] - XXXX-XX-XX

Version majeure : refonte de la lib et passage de toutes les dépendances en dernière version majeure. Voir la section « Mise à jour depuis la version 3.x » du README.

### Changements incompatibles
- PHP 8.4 minimum (contrainte `^8.4` au lieu de `>=8.3`), requis par Symfony 8 et PHPUnit 13 #6
- `symfony/http-foundation` et `symfony/mime` en `^8.1` (au lieu de `^7.3`) : les projets en Symfony 7 restent sur la 3.x #6
- `setUrl()` n'accepte plus que les URL en `https://` (message « malformed url : https required », au lieu de « malformed url : missing http|https »), pour que la clé d'API ne transite jamais en clair ; vérifier avant la mise à jour qu'aucune URL Comélus enregistrée n'utilise `http://` #4
- Fichiers (`File`) et annexes (`Annexe`) contrôlés comme le fait l'API v2 de Comélus, pour échouer avant l'envoi plutôt que sur un refus 400 : nom obligatoire (`""`, `"0"` et un texte composé d'espaces refusés, « … name must be not empty »), rang d'annexe supérieur ou égal à 1 (« annexe rank must be greater than 0 ») ; le rang d'un fichier peut toujours valoir 0 #4
- Dossier (`Dossier`) contrôlé comme le fait l'API v2 de Comélus : nom limité à 511 octets (Comélus refuse à partir de 512), caractères autorisés restreints à ceux de Comélus (lettres, chiffres, espaces, ponctuation, symboles monétaires, `°` et `+` ; « dossier name contains forbidden characters ») ; nom, description et identifiant de liste de diffusion `""` ou `"0"` refusés ; message « dossier mailingListId is not a valid UUID » (au lieu de « … is not id valid ») #4
- Deux contrôles vont volontairement plus loin que Comélus, qui accepte ces valeurs sans qu'elles aient de sens : un texte composé d'espaces (nom et description du dossier, noms des fichiers et annexes) et un nom de dossier terminé par un retour à la ligne sont refusés #4
- `Dossier`, `File`, `Annexe` et `ComelusException` sont `final` (ni héritage ni double de test possibles) ; `ComelusWrapper` ne l'est pas, pour que les consommateurs puissent le simuler dans leurs tests #4
- Arguments nommés : le paramètre `$uploadedfile` des constructeurs de `File` et `Annexe` devient `$uploadedFile` (le getter devient `getUploadedFile()`, sans effet pour les appelants car PHP ne distingue pas la casse des noms de méthodes) #4

### Évolutions
- Catégorie des fichiers (`File`) facultative : `null`, `""` ou un texte blanc sont envoyés vides et Comélus crée le dossier sans catégorie ; `getCategory()` renvoie alors `""` #4
- Annexes d'un fichier facultatives (`[]` par défaut) ; `File::getAnnexes()` renvoie toujours un tableau #4
- Les exceptions `ComelusException` conservent l'exception d'origine (`getPrevious()`), par exemple l'erreur réseau du client HTTP ou l'erreur de décodage JSON #4
- Identifiant de liste de diffusion : tout UUID RFC 4122 accepté quelle que soit sa version, comme par Comélus ; un retour à la ligne final est refusé #4
- Typage complet de l'API publique (types natifs et annotations, dont le type de retour `array` de `createDossier()`), exploitable par l'analyse statique des projets qui utilisent la lib #4
- [Technique] Mise à jour de l'environnement : image Docker PHP 8.4 (version minimale supportée, mbstring installé quand l'image ne le fournit pas), Makefile, PHPStan 2.3 (niveau 10), ECS 13.3 (PSR-12), couverture de code à 100 % #4 #6
- [Technique] Mise à jour des dépendances de développement : PHPUnit 13, `symfony/uid` 8, `nyholm/psr7` 1.8.3 #6
- [CI] Image par version de PHP et tests sur PHP 8.4, 8.5 et 8.6 (sans couverture sur 8.6, faute de Xdebug compatible), PHPStan et ECS sur PHP 8.4, `composer validate` et `composer audit`, analyse Sonar, contrôle des standards Libriciel #4 #6

### Modifications
- Modernisation du code (syntaxe PHP 8, `declare(strict_types=1)`) #4
- README réécrit : exemples, contrôles avant l'envoi, gestion des erreurs, mise à jour depuis la 3.x #4

### Corrections
- Réponse de l'API vide ou non JSON : `ComelusException` (code 500) au lieu d'une `TypeError` (`check()`, `getMailingLists()`…) ou d'un `null` renvoyé sans erreur (`createDossier()`) #4
- Réponse d'erreur de l'API dont le `message` n'est pas un texte (liste de messages de validation par exemple) : `ComelusException` avec la raison HTTP au lieu d'une `TypeError` ; un `message` vide est aussi remplacé par la raison HTTP #4
- Clé d'API terminée par un retour à la ligne acceptée par `setApiKey()` (puis envoyée telle quelle dans l'en-tête `Authorization`) #4
- URL terminée par un retour à la ligne acceptée par `setUrl()` #4
- URL terminée par `/` : les requêtes partaient vers `https://…//api/v2/…` ; la barre finale est désormais retirée par `setUrl()` #4
- Fichier ou annexe supprimé (ou devenu illisible) entre sa création et `createDossier()` : `ComelusException` (code 400, « … file not readable ») au lieu d'un warning PHP suivi d'une exception de `symfony/mime` #4
- Type MIME d'un fichier non reconnu : un en-tête `Content-Type` vide était envoyé ; il est désormais déduit du nom du fichier #4

### Suppressions
- Suppression du champ `version` du `composer.json` : la version est désormais déterminée par les tags git #4
- Les classes de test ne sont plus chargées par l'autoload des projets qui utilisent la lib (`autoload-dev`) #4

## [3.0.1] - 2026-12-21
Ce patch corrige des failles de sécurité

### Sécurité
- [CVE-2026-24765] (criticité HAUTE) phpunit/phpunit : montée en 12.5.50, désérialisation non sûre dans la couverture de code des tests PHPT #4
- [CVE-2025-64500] (criticité HAUTE) symfony/http-foundation : montée en 7.4.27, analyse incorrecte de PATH_INFO permettant un contournement d'autorisation #4
- [CVE-2026-108082] (criticité HAUTE) symfony/http-foundation : montée en 7.4.27, ReDoS dans HeaderUtils::split() via l'en-tête Cache-Control #4
- [CVE-2026-149603] (criticité HAUTE) symfony/http-foundation : montée en 7.4.27, requêtes multipart forgées faisant pointer FileBag vers n'importe quel fichier du serveur #4
- [CVE-2026-149628] (criticité HAUTE) symfony/http-foundation : montée en 7.4.27, noms de paramètres permettant de modifier des URI signées par UriSigner #4
- [CVE-2026-151726] (criticité HAUTE) symfony/http-foundation : montée en 7.4.27, PdoSessionHandler ignore les options TLS des URL PostgreSQL et envoie le mot de passe en clair #4
- [CVE-2026-149604] (criticité HAUTE) symfony/mime : montée en 7.4.27, UTF-8 invalide dans un en-tête épuisant la mémoire du processus #4
- [CVE-2026-149605] (criticité HAUTE) symfony/mime : montée en 7.4.27, noms d'affichage forgés provoquant un backtracking de plusieurs secondes #4
- [CVE-2026-149606] (criticité HAUTE) symfony/mime : montée en 7.4.27, longues suites d'espaces dans les en-têtes provoquant un temps de traitement quadratique #4
- [CVE-2026-45067] (criticité HAUTE) symfony/mime : montée en 7.4.27, injection d'en-têtes e-mail / de commandes SMTP via CRLF dans Address #4
- [CVE-2026-118514] (criticité MOYENNE) symfony/http-foundation : montée en 7.4.27, requêtes HEAD contournant l'option methods des règles access_control #4
- [CVE-2026-121619] (criticité MOYENNE) symfony/http-foundation : montée en 7.4.27, le raccourci private_ranges des proxys de confiance accepte des adresses IPv4 mappées, 6to4, Teredo ou NAT64 #4
- [CVE-2026-133748] (criticité MOYENNE) symfony/http-foundation : montée en 7.4.27, NoPrivateNetworkHttpClient avec sous-réseaux personnalisés laisse passer les adresses IPv4 mappées #4
- [CVE-2026-135802] (criticité MOYENNE) symfony/http-foundation : montée en 7.4.27, URL générées pouvant pointer vers un hôte choisi par le client #4
- [CVE-2026-149601] (criticité MOYENNE) symfony/http-foundation : montée en 7.4.27, gestionnaires de session sans verrou permettant de recréer une session détruite par une déconnexion #4
- [CVE-2026-149602] (criticité MOYENNE) symfony/http-foundation : montée en 7.4.27, valeurs malformées dans un en-tête Forwarded de confiance permettant au client de choisir son IP #4
- [CVE-2026-149622] (criticité MOYENNE) symfony/http-foundation : montée en 7.4.27, en-têtes Forwarded sur plusieurs lignes permettant au client de choisir son IP #4
- [CVE-2026-151222] (criticité MOYENNE) symfony/http-foundation : montée en 7.4.27, chaînes de requête lues différemment permettant d'empoisonner le cache HTTP d'une autre URL #4
- [CVE-2026-48736] (criticité MOYENNE) symfony/http-foundation : montée en 7.4.27, IpUtils::PRIVATE_SUBNETS omet les formes de transition IPv6 (contournement SSRF) #4
- [CVE-2026-149607] (criticité MOYENNE) symfony/mime : montée en 7.4.27, envoi vers un autre domaine quand la partie locale d'une adresse contient des chevrons #4
- [CVE-2026-45070] (criticité MOYENNE) symfony/mime : montée en 7.4.27, injection d'en-têtes via des caractères non autorisés dans les noms de paramètres #4
- [CVE-2026-150267] (criticité FAIBLE) symfony/http-foundation : montée en 7.4.27, sessions chiffrées par SodiumMarshaller stockées en clair lors d'une simple mise à jour d'horodatage #4
- [CVE-2026-149608] (criticité FAIBLE) symfony/mime : montée en 7.4.27, DkimSigner ne signe pas les en-têtes de la partie corps #4
- [CVE-2026-46644] (criticité FAIBLE) symfony/polyfill-intl-idn : montée en 1.43.0, équivalence non sûre des libellés xn-- décodés en ASCII #4

### Évolutions
- [Technique] Mise à jour des dépendances : Symfony 7.4.27 (LTS), PHPUnit 12.5.50, nyholm/psr7 1.8.3 #4
- [Technique] Relèvement des versions minimales : symfony/http-foundation 7.4.27, symfony/mime 7.4.27 #4

## [3.0.0] - 2025-09-19

### Evolutions
- Mise à jour de sécurité (composer et npm)
- PHP >= 8.3
- Ajout des nouvelles entrées d’API de ComElus (api/v2)

### Modifications
- De la préparation de l'envoie pour la création des dossiers

### Suppressions
- Suppression des appels API de ComElus v1

## [2.0.0] - 2024-01-10

## [1.0.1] - 2020-06-15

## [1.0.0] - 2020-06-02
