# Service QR patient

Petit programme Spring indépendant de Digit-medico. Il lit les identifiants de la table `patient`, crée les QR manquants et s'arrête.

## Configuration

Variables facultatives : `DB_URL`, `DB_USER`, `DB_PASSWORD`, `QR_STORAGE`, `PATIENT_PAGE_URL`.
Les valeurs par défaut visent la base locale `Medecine`, l'utilisateur MySQL `root`, le dossier `/usr/local/cdn` et une page PHP locale.

Sur le réseau Wi-Fi, configurez `PATIENT_PAGE_URL` avec l'adresse LAN du PC, par exemple `http://192.168.1.20/patient.php?id=`. Ne mettez pas `localhost` dans les QR destinés aux téléphones.

## Lancement

```bash
mvn compile exec:java
```

Le compte qui lance le programme doit pouvoir écrire dans `/usr/local/cdn`. Le format JPEG est conservé pour correspondre au chemin demandé ; un QR en PNG est généralement plus net si le format peut changer.

Copiez `apache/patient.php` dans le DocumentRoot Apache et adaptez `apache/000-default-qr.conf.example` à la configuration active. Apache doit pouvoir lire `/usr/local/cdn`. Cette configuration système n'est pas appliquée automatiquement par ce projet.
