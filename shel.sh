#! /bin/bash

#l'option -n de la commande echo empeche le retour a la ligne
#echo -n "je suis informaticien "

#variable contenant le retour d'une commande
#somme=`ls`
#echo "$somme"

#lecture d'une variable
#read -p "entrer un nombre " a
#echo "$a"

# $#: affiche le nombre de parametre
# $0: afffiche le nom du fichier
# ${x}: affiche le paramettre x
# $*: affiche tous les parametre en une chaine
# $@: affiche tous les parametre un par un
# $1 a $9: arametre 1 a 9

#la commande let permet d'effectuer des operation numerique
#a=15
#b=5
#let somme=a+b
#echo "$somme"


#la commande unset permet de desalouer de l'espace memoire
# unset somme


#operateur arithmetique : +,-,%,/,*,**(puissanse)
#affectation : =,+=,-=,/=,%=,
#comparaison pour les nombre 
# -lt:<
# -gt:>
# -le:<=
# -ge:>=
# -eq:==
# -ne:!=

#comparaison logique
# &&:et
# ||:et
# !:not

#comparaison pour les chaines de caracteres
# =:egalite
# !=:difference
# -z:chaine vide
# -n:chaine non vide 

#operateur sur les fichiers
# -e:l'existence d'un fichier ou repertoire
# -z:fichier vide


# algorithme pour verifier la pariete d'un nombre
#read -p "entrer un nombre " a
#let n=a%2
#if [ $n -eq 0  ]
#then
#echo "$a est paire"
#else
#echo "$a est impaire"
#fi


#verifier la validiter d'une chaine de caractere,la chaine de caractere doit avoir 5 caracteres,la premiere en majuscule 
#read -p "entrer un mot  " mot
#tem=`echo "$mot"|grep -oE '^[A-Z].{3}[a-z]$'`
#if [ "$mot" = "$tem" ] 
#then
#echo "chaine valide "
#else
#echo " chaine invalide"
#fi


#case $1 in 
#"--help")
# echo "voici l'aide de cette commande";;
#"-l")
#   ls;;
#*)
# echo "ereur" 
#esac


#algorithme qui affiche les nombre entiers naturel strictement positif allant de 1 a n
#read -p "entrer un nombre" nb
#i=1
#while [ $i -le $nb ] 
#do
# echo "$i"
# let i=i+1
#done

#read -p "entrer un nombre" nb
#for i in `seq 1 $nb`  
#do
# echo "$i"
#done



#table de multiplication
#read -p "entrer la base de l'intervalle " a
#read -p "entrer la limite de l'intervalle " b
#read -p "entrer votre nombre" n
#while [ "$a" -le "$b" ]
#do
#	for i in `seq 1 $n`
#	do	let re=a*i
#		echo "$a"×"$i"="$re"
#	done
#	let a=a+1
#	echo  "  "	
#done


#declaration des constantes
#declare -r moi="henri"


#algo pour supprimer les processus en arriere plan
#for i in `jobs -p`
#do
#kill -kill $i
#sleep
#done

#algo pour un compte a rebout
#read -p "entrer un nombre  " n
#i=$n
#while [ $i -gt 0 ]
#do
#echo -ne "decompte:$i \r"
#sleep 1
#let i=i-1
#done 


#longueur d'une chaine de caractere
#ch="mon amie"
#l=${#ch}
#echo "la longeurde la chaine est $l "


#mettre un motif en majucule 
#ch="mon petit"
#l=${ch^^[m]}
#echo "$l"

#mettre un motif en minuscule
#ch="Mon petit"
#l=${ch,,[M]}
#echo "$l"

#extraitre un mot
#ch="je suis un informaticien"
#cut=${ch:0:7}
#echo "$cut"

#declaration des tableaux
#declare -a tab=(1 3 5 34 23 23)
#echo ${tab[@]}

#tableau assosiatif
#declare -A tab=(["nom"]=foyem ["prenom"]=yvan ["tache"]=informaticien)
#echo ${tab[@]}


#matrice
#declare -A matrice=([0:0]=1 [0:1]=2 [1:0]=3 [1:1]=4)
#for i in `seq 0 1`
#do
#	for j in `seq 0 1`
#	do
#		echo -n  "${matrice[$i:$j]} "
#	done
#	echo
#done
  

##fonction
pariete(){
if [ $(($1 % 2)) -eq 0 ]
then 
	echo "$1 est paire"
else
	echo "$1 est impaire"
fi
}

read -p "entre un nombre " a
echo "$(pariete $a)"
