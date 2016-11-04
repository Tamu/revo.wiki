La fonction validation de mutation permet de basculer les objets cadastrals de la catégorie mutation à la catégorie Mensuration (validé)


**Dans le Ruban REVO**

![Revo plugin](images/ruban-validation-mutation.png)

1. La validation de mutation bascule directement tous les objets des calques MUT à MO
Validation de mutation

![Revo plugin](images/valdation-mutation.png)

 
### Configuration des objets validés ou supprimés
Il est possible de personnaliser des exceptions dans le traitement des objets. Dans le fichier Config-MOVD.xml (placé dans le dossier Shared), il est possible de modifier la section nommé `revo/validate-mutation`.

Ajouter ou supprimer une ligne :   `<exeption layer="CALQUE*">ACTION**</exeption>`

- CALQUE : inscrire le "nom du calque" (il est possible d'utiliser le joker : *)
- ACTION : avec la valeur "DELETE" les objets sont supprimé et avec la valeur "IGNORE" aucune action est appliquée (par défault tous les objets MUT sont déplacés dans MO)
