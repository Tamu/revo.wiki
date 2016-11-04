La fonction permet de créer un rapport de type Etat desciriptif technique.


**Dans le Ruban REVO**

![Revo plugin](images/ruban-edt.png)
 
1. Sélectionner les numéros de parcelles qui doivent être inclus dans l'état descriptif technique via le bouton sélectionner à l'écran.
2. Valider pour créer le rapport

Remarque : Le dossier définit par défaut et le bureau de l'utilisateur


### Mise à jour des numéros de bâtiments (MàJ des n° des bâtiments)
Pour la mise à jour de la relation entre le n° du bâtiment et de son périmètre. Un outil est disponible dans la palette Geo Tools. 
1. Sélectionner les périmètres de bâtiments
2. Si demandé, sélectionner le numéro du bâtiment (sinon la détection est automatique)


### Personnaliser l'entête du rapport
Le gabarit du rapport est au format HTML, il est possible de le modifier directement dans un éditeur de texte ou un editeur HTML spécialisé (connaissance du language HTML conseillé) :

`Shared\EDT_Template.htm`

Dans le code HTML, il est possible d'inclure des variables :

`[ [User] ]  : Nom de l'utilisateur`

`[ [Date] ]  : Date du jour`

`[ [Hour] ]  : Heure`

(Mettre le nom des variables avec les crochets mais sans espaces)

