La fonction Ordre de tracé permet d'organiser la mise en avant/arrière des plans cadastraux selon une logique définit dans le fichier de configuration nommé Config-MOVD.xml (dans le dossier REVO/Shared).


**Dans le Ruban REVO** 
![Revo plugin](images/ordre-trace.png)

1. Au lancement de la commande les objets sont réorganisé automatiquement
 

Remarque : 

- L'ordre de tracé peux être modifié en éditant le fichier Config-MOVD.xml. Modifier l'ordre en triant les lignes entre les balises nommée `draworder`.

### Exemple de mise en avant
(chaque ligne place les objets aux dessus, la ligne 6 est donc tout dessus ) :

`<draworder>`

`<ontop layer="MO_COM">LWPOLYLINE</ontop>`

`<ontop layer="MO_RPL_CA">LWPOLYLINE</ontop>`

`<ontop layer="MO_RPL">LWPOLYLINE</ontop>`

`<ontop layer="RPT_BF_NOUVELLE_LIMITE">LWPOLYLINE</ontop>`

`<ontop layer="MO_CS_PTS">INSERT</ontop>`

`<ontop layer="MO_BF_PTS">INSERT</ontop>`

`</draworder>`

 