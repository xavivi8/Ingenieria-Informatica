#!/bin/bash
# Autor: Francisco Javier Martin-Lunas Escobar
# Descripcion: Escribir por pantalla los usuarios que no son del sistema 

if [ ${#} -eq 0 ];then
	while IFS= read -r linea;do
		echo "${linea}"
		uid=$(echo ${linea} | cut -d: -f3)
		uid2="${linea#*:*:}"
		uid2="${uid2%%*:}"
		echo "${uid2}"
		if [[ ${uid} -ge 1000 ]];then
			dir_usu=$(echo ${linea} | cut -d: -f6 | cut -d/ -f2)
			if [[ ${dir_usu} != "home" ]];then
				usu=$(echo ${linea} | cut -d: -f5)
				echo "El usuario ${usu} si directorio no esta en home, esta en ${dir_usu}"
			fi
		fi
	done < /etc/passwd
else
	echo "ERROR, los argumentos deben de ser 0" >&2
	exit 1
fi
exit 0
