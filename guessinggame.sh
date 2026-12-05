#!/bin/bash

# Jeu : deviner le nombre de fichiers dans le répertoire actuel

function compter_fichiers {
    ls -A | wc -l
}

nb_fichiers=$(compter_fichiers)
reponse=-1

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while [[ $reponse -ne $nb_fichiers ]]
do
    read -p "Entrez votre estimation : " reponse

    if [[ ! $reponse =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier valide."
        reponse=-1
    elif [[ $reponse -lt $nb_fichiers ]]
    then
        echo "Trop bas ! Essayez encore."
    elif [[ $reponse -gt $nb_fichiers ]]
    then
        echo "Trop haut ! Essayez encore."
    else
        echo "Félicitations ! Vous avez deviné le bon nombre : $nb_fichiers fichiers."
    fi
done
