La liste est non exhaustive, merci d'avance pour vos sujétions et questions.

## `#BL` : Bloc
Insertion et modification des propriétés de blocs.

- `Nom du bloc` : le 1er paramètre est obligatoire (possibilité d'utiliser un jocker avec * )
   importer un bloc : >NomCalque
   purger un bloc : <NomCalque
- `Space` = *Nom de l'espace papier*/ Current / Paper / Model (défault)
- `XYZInsertionPoint` = 0,0,0
- `?Rotation` = 0-360 (en fonction de l'unité du dessin)
- `?XInsertionPoint` = val (si facteur unique Y et Z ne sont pas nécessaire)
- `YInsertionPoint` = val (si facteur 2D le Z n'est pas nécessaire)
- `ZInsertionPoint` = val (si facteur 3D)
- `TrueColor` = 1-255 / R,V,B / ByLayer / ByBlock
- `Layer` : Nom du nouveau calque
- `Annotative` : 1 / 0 (activé/désactivé)
- `PaperOrientation` : 1 / 0 (activé/désactivé)
- `!nomAttribut` : contenu de l'attribut  ("!" : obligatoire pour définir les attributs)

**Exemple spécifique de la commande :**

`#BL;>X:\Dossier1\Dossier2\Library\;

La commande recherche tout les blocs du dossier puis met à jour les blocs (écrasement des blocs)

