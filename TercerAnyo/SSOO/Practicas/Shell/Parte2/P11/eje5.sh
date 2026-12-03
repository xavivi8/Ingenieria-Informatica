#!/bin/bash
#Autor:Francisco Javier Martin-Lunas Escobar
#Descripcion: renombrar script nombre.###.sh donde nombre el el nombre del script sin extension, ### es un numero secuencial
# que comienza en 000 e incrementa con cada script renombrado
ruta="prueba/bin"
secuencia=0
secuenciaDec=0
secuenciaCen=0
while IFS= read -r linea;do
	if [ -f "${ruta}/${linea}" ];then
		read -r primera < "${ruta}/${linea}"
		if [[ "${primera]" == "#!/"* ]];then
			nombre="${linea%.*}"
		else
			echo "${linea} no es un script"
		fi
	else
		echo "${linea} no es un archivo"
	fi
done < <(ls "${ruta}")
exit 0
