#!/bin/bash
#Autor: Francisco Javier Martin-Lunas Escobar
#Descripcion: mostrar que grupos tiene usuario asignados
ruta="/etc/group"

grupos_asig=0
while IFS= read -r linea;do
	usu="${linea##*:}"
	echo "${usu}"
	if [ -n "${usu}" ];then
		grupos_asig=$(( ${grupos_asig}+1 ))
		echo "Grupo con usuario asignado: ${linea%%:*}"
	fi
done < "${ruta}"
echo "Total de grupos con usuario asignado: ${grupos_asig}"
exit 0
