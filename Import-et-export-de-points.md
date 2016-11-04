L'importation et l'exportation des points peuvent être configurées dans le fichier paramétrique format.xml. Pour personnaliser la relation entre nature et block, il est nécessaire d'attribuer pour chaque nature un block (définit par le nom du block ainsi que par ces attributs).

Le traitement de l'altitude varie selon l'option d'importation (3D ou 2D), voir les remarques de la fonction de plan Topographique.


## La codifications par défaut de REVO
[Télécharger la liste aux formats Excel](../raw/master/install/example/codes_natures.zip)


### Domaine : Mensuration
- 11	PFP3 : Borne
- 12	PFP3 : Cheville
- 13	PFP3 : Croix
- 14	PFP3 : Pieux
- 16	PFP1-2 : Borne (code 1)
- 17	PFP1-2 : Cheville (code 2)
- 18	PFP1-2 : Croix, pieux (code 4)
- 19	PFP1-2 : Non-matérialisé (code 6), point inaccessible
- 25	CS : Point non matérialisé, mais défini exactement (angle net, etc.)
- 26	CS : Point non matérialisé, non défini exactement
- 35	OD : Point non matérialisé, mais défini exactement (angle net, etc.)
- 36	OD : Point non matérialisé, non défini exactement
- 61	BF : Borne
- 62	BF : Cheville
- 63	BF : Croix
- 64	BF : Pieux
- 65	BF : Point non matérialisé, mais défini exactement (angle net, etc.)
- 66	BF : Point non matérialisé, non défini exactement

### Domaine : Electricité
- 1	Point de répérage sur conduite d"électricité
- 2	Cabine de distribution
- 3	Poteau
 
### Domaine : Téléphone
- 4	Point de répérage sur conduite Téléphone (TT)
- 5	Chambre à dalle TT
- 6	Chambre à regard TT
- 7	Poteau
 
### Domaine : Topo 
- 8	Point terrain
- 9	Arbre
- 88	Pied de mur
- 89	Haut de mur
- 93	Bord de route
- 94	Trottoir
- 96	Escalier
- 97	Point coté
- 98	Point de ligne de rupture
- 99	Faîte, corniche

### Domaine : Eclairage public
- 20	Point de repérage sur conduite d'éclairage public
- 21	Cabine de distribution
- 22	Candélabre
- 23	Chambre d"éclairage

### Domaine : Gaz
- 30	Point de répérage sur conduite de gaz
- 31	Vanne
- 32	Manchon
- 33	Réduction

### Domaine : Impl
- 38	Point à implanter issu du projet (projet)
- 39	Point issu de l'implantation sur le terrain (contrôle)

### Domaine : Eau potable
- 40	Point de répérage sur conduite d'eau potable
- 41	Vanne
- 42	Chambre de vannes
- 43	Borne hydrante
- 44	Manchon
- 45	Purge
- 46	Compteur
- 47	Réduction
- 48	Chambre de captage
- 49	Réservoir, fontaine

### Domaine : TV
- 50	Point de répérage sur conduite TV
- 51	Armoire téléreseau
- 52	Antenne téléreseau
- 53	Chambre téléreseau

### Domaine : Eaux Claires
- 70	Point de répérage sur conduite EC
- 71	Chambre EC
- 72	Chambre EC enterrée
- 73	Grille
- 74	Séparateur
- 75	Ouvrage spécial EC (attribut commentaire : fontaine, ...)
- 76	Relevage
- 77	Exutoire
- 78	Gueulard
- 79	Déversoir

### Domaine : Eaux Usées
- 80	Point de répérage sur conduite EU
- 81	Chambre EU
- 82	Chambre EU enterrée
- 83	Fosse septique
- 84	Séparateur
- 85	Ouvrage spécial EU (attribut commentaire)
- 86	Relevage

### Domaine : Eaux unitaires
- 90	Point de répérage sur conduite unitaire
- 91	Chambre unitaire
- 92	Chambre unitaire enterrée
- 95	Ouvrage spécial EM (attribut commentaire)





