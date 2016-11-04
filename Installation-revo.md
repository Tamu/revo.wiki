REVO est un plugin AutoCAD, il s'agit donc d'un programme fonctionnant à l'intérieur d'AutoCAD. L'installation du plugin REVO est automatisée via l'installateur qui dans un premier temps copie le programme et dans un deuxième active ce plugin au démarrage d'AutoCAD.

## Procédure d'installation:
1. Télécharger l'installateur [REVO.bundle.zip le dossier Install](../raw/master/install/REVO.bundle.zip)
2. Décompresser et placer le dans le dossier Plugin D'AutoCAD `C:\Program Files\Autodesk\ApplicationPlugins `ou `%appdata%\Autodesk\ApplicationPlugins`
3. Lancer AutoCAD, si nécessaire charger le menu avec REVOMENU

## Configuration de REVO avec un espace partagé
Dans les options du plugin vous avez la possibilité de configurer un espace partagé.

Exemple :   X:\AutoCADshared\revo-shared.xml   (il est nécessaire d'avoir crée un environnement partagé auparavant: [plus d'info](environnement-partage))

## Configuration AutoCAD
Pour éviter de déverrouiller la fonction de création du model Interlis, AutoCAD doit autoriser les fenêtres/dessins multiples (commande : SDI = 0).

Le mode Ruban, n'est pas obligatoire mais favorise l'apprentissage et garantie les meilleures habitudes pour les futures fonctions.