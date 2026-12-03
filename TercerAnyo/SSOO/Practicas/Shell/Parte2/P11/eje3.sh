#!/bin/bash
# Autor: Francisco Javier Martin-Lunas Escobar
# Descripcion: Informar si en /bin hay archivos que para el grupo o otros usuarios tenga permisos de lectura o escritura
ruta="pruebas/bin"
encontrado=0
while IFS= read -r linea;do
	echo "${linea}"
	n_arch="${linea##* }"
	echo "${n_arch}"
	if [[ "${linea}" == -* ]];then
		if [[ "${linea:4:2}" == *[rw]* || "${linea:7:2}" == *[rw]*  ]];then
			echo "El archivo ${n_arch} tiene permiso de lectura o escritura para el grupo u otros"
			encontrado=1
		fi
	fi
done < <(ls -l "${ruta}")
if [ ${encontrado} -eq 0 ];then
	echo "No hay archivos con permisos de escritura o lectura para gurpos u otros"
fi
exit 0
