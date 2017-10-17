REVO est un plugin AutoCAD, il s'agit donc d'un programme fonctionnant à l'intérieur d'AutoCAD. L'installation du plugin REVO est automatisée via l'installateur qui dans un premier temps copie le programme et dans un deuxième active ce plugin au démarrage d'AutoCAD.

## Procédure d'installation:
1. Télécharger l'installateur [REVO.bundle dans le dossier Install](https://minhaskamal.github.io/DownGit/#/home?url=https://github.com/Tamu/revo/tree/master/install/REVO.bundle)
2. Décompresser et placer le dans le dossier Plugin D'AutoCAD :
 installation général : `C:\Program Files\Autodesk\ApplicationPlugins`
 ou installation pour l'utilisateur : `%appdata%\Autodesk\ApplicationPlugins`
3. Lancer AutoCAD, si nécessaire charger le menu avec REVOMENU

Sécurité : Voir ci-dessous pour l'activation de la DLL dans Windows

## Mise à jour d'une installation existante:
1. Supprimer l'ancien dossier `C:\Users\%user%\AppData\Roaming\Revo`
2. Télécharger l'installateur [REVO.bundle.zip le dossier Install](https://minhaskamal.github.io/DownGit/#/home?url=https://github.com/Tamu/revo/tree/master/install/REVO.bundle)
3. Décompresser et remplacer le dossier Plugin D'AutoCAD :
  installation général : `C:\Program Files\Autodesk\ApplicationPlugins\REVO.bundle `
  ou installation uniquement pour l'utilisateur courant : `%appdata%\Autodesk\ApplicationPlugins\REVO.bundle`
4. Lancer AutoCAD, si nécessaire charger le menu avec `REVOMENU`

Sécurité : Voir ci-dessous pour l'activation de la DLL dans Windows

## Configuration de REVO avec un espace partagé
Dans les options du plugin vous avez la possibilité de configurer un espace partagé.

Exemple :   X:\AutoCADshared\revo-shared.xml   (il est nécessaire d'avoir crée un environnement partagé auparavant: [plus d'info](Environnement-partag%C3%A9))

## Configuration AutoCAD
Pour éviter de déverrouiller la fonction de création du model Interlis, AutoCAD doit autoriser les fenêtres/dessins multiples (commande : SDI = 0).

Le mode Ruban, n'est pas obligatoire mais favorise l'apprentissage et garantie les meilleures habitudes pour les futures fonctions.

## Sécurité : Débloquer et valider le plugin
Si aucun, menu ne se charge après lancement de la fonction REVOMENU dans AutoCAD. Contrôler que la DLL soit débloqué :
`Autodesk\ApplicationPlugins\REVO.bundle\Contents\Windows-x64\plugin00.dll` 

Cliquer sur le bouton droite du fichier DLL puis Propriétés
![Revo plugin](images/secu-win10.png)