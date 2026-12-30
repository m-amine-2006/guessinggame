#!/usr/bin/env bash

count_files() {
    ls -1 | wc -l
}

actual_files=$(count_files)
guess=-1

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [ "$guess" -ne "$actual_files" ]; do
    read -r -p "Entrez votre estimation : " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre entier valide."
    elif [ "$guess" -lt "$actual_files" ]; then
        echo "Votre estimation est trop basse. Essayez encore."
    elif [ "$guess" -gt "$actual_files" ]; then
        echo "Votre estimation est trop haute. Essayez encore."
    fi
done

echo "Félicitations ! Vous avez deviné le bon nombre de fichiers ($actual_files)."
