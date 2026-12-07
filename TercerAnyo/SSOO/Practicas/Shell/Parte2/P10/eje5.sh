#!/bin/bash
#Autor: Francisco Javier Martin-Lunas Escobar
#Descripcion: Comprobar si las GIDs que se pasan por argumentos corresponden a grupos válidos del sistema

ruta="/etc/group"
if [ ${#} -gt 0 ];then
	valido=0
	for arg in "${@}";do
		encontrado=0
		while IFS= read -r linea;do
			gid="${linea#*:*:}"
			gid="${gid%:*}"
			if [[ "${arg}" == "${gid}" ]];then
				encontrado=$(( ${encontrado}+1 ))
			fi
		done < "${ruta}"
		if [ ${encontrado} -eq  0 ];then
			echo "El argumento ${arg} no es un gid valido"
		else
			valido=$(( ${valido}+1 ))
			echo "El argumento ${arg} es un gid valido"
		fi
	done
	echo "Hay en total de ${valido} gid validos y $(( ${#}-${valido} )) invalido"
else
	echo "Es necesario que pase GID como argumentos"
fi
exit 0
