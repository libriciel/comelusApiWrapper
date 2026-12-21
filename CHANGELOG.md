# Changelog
All notable changes to this project will be documented in this file.

## [3.0.1] - XXXX-XX-XX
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
