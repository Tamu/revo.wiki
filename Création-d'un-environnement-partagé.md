L'objectif d'un environnement partagé est de permettre à l'utilisateur et à l'administrateur de faciliter la configuration et l'utilisation du logiciel AutoCAD.

Pour conserver une homogénéité dans les configurations des imprimantes, des plumes ainsi que des palettes d'outils (ToolPalettes), etc., il est nécessaire de mettre à disposition un espace disque partagé avec des droits de lecture et d'écriture spécifiques.

Pour éviter des conflits de versions lors de la migration des différentes versions d'AutoCAD, il est préférable de créer un espace partagé par version de fichier DWG (changement de version de fichier DWG toutes les 3 versions d'AutoCAD).

Il est recommandé de mettre en lecture seule tous les dossiers suivants (seul le Super User aura les droits d'écriture).

## La structure suivante permet d'avoir un espace partagé optimisé
- `X:\AutoCADshared\Actions`
- `X:\AutoCADshared\Plotters`
- `X:\AutoCADshared\Plotters\PMP Files`
- `X:\AutoCADshared\Template`
- `X:\AutoCADshared\Plot Styles`
- `X:\AutoCADshared\Support\ToolPalette`

## Configuration du profil REVO
Pour faciliter la configuration de REVO, il est préférable d'utiliser les mêmes chemins d'accès (cibler les mêmes répertoires que l'espace partagé d'AutoCAD)

Les options de REVO sont accessible dans le ruban REVO, groupe de fonctions Options via la flèche en bas à droite (ou la commande REVOOPTIONS).

Le bouton **Créer un espace partagé** permet de mettre en place automatique un dossier partagé sur le réseau.
![Revo plugin](wiki/images/options.png)

Il est important que chaque utilisateur sélectionne au moment du 1er login le fichier de configuration partagé (exemple: X:\AutoCADshared\revo-shared.xml).


### Configuration manuel :

1. Editer le fichier XML (pour chaque utilisateur) :  `%appdata%\revo\revo-perso.xml`
2. Ajouter la ligne (sous "<revo><config>") : 
     `<cloudconfig>X:\AutoCADshared\revo-shared.xml</cloudconfig>`
3. Enregistrer et fermer le fichier XML

## Configuration du profil AutoCAD
Dans les options d'AutoCAD, il est nécessaire d'adapter les chemins des différentes préférences.

1. Chemin de recherche des fichiers de support de l'imprimante:
- Actions `X:\AutoCADshared\Actions`
2. Chemin de recherche des fichiers de support de l'imprimante:
- Printer `X:\AutoCADshared\PlottersXXX`
- Printer description `X:\AutoCADshared\PlottersXXX\PMP Files`
- Plot Styles `X:\AutoCADshared\Plot Styles`
3. Paramètres du gabarit:
- Template `X:\AutoCADshared\Template`
4. Palettes d'outils:
ToolPalette `X:\AutoCADshared\Support\ToolPaletteXXX`


Tous les autres paramètres restent pointés dans le profil de l'utilisateur.

