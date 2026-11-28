#!/bin/bash
#Autor: Francisco Javier Martin-Lunas Escobar
#Descripcion: renombre los archivos ejecutables de /pruebas/bin para que acaben en .sh, solo si no acaba ya en .sh

dir="pruebas/bin"
arch=$(ls -l "${dir}")

while IFS= read -r linea;do
	if [[ "${linea}" == -* ]];then
		n_arch="${linea##* }"
		if [[ "${n_arch}" != *.sh ]];then
			ruta="${dir}/${n_arch}"
			if [ -x ${ruta} ];then
				if [ -e "${ruta}.sh" ];then
					echo "No renombre ${ruta}, ya existe un ${ruta}.sh" >&2
				else
					echo "Renombro ${ruta}"
					mv "${dir}/${n_arch}" "${dir}/${n_arch}.sh"
				fi
			fi
		fi
	fi
done <<< "${arch}"
