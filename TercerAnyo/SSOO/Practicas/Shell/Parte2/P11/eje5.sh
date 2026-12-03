#!/bin/bash
#Autor:Francisco Javier Martin-Lunas Escobar
#Descripcion: renombrar script nombre.###.sh donde nombre el el nombre del script sin extension, ### es un numero secuencial
# que comienza en 000 e incrementa con cada script renombrado
ruta="prueba/bin"
sec=0
secDec=0
secCen=0
while IFS= read -r linea;do
	if [ -f "${ruta}/${linea}" ];then
		read -r primera < "${ruta}/${linea}"
		if [[ "${primera]" == "#!/"* ]];then
			nombre="${linea%.*}"
			n_nombre="${nombre}.${secCen}${secDec}${sec}.sh"
			sec=$(( ${sec}+1 ))
			if [ ${sec} -eq 10 ];then
				sec=0
				secDec=$(( ${secDec}+1 ))
			fi
			if [ ${secDec} -eq 10 ];then
				secDec=0
				secCen=$(( ${secCen}+1 ))
			fi
			mv "${ruta}/${linea}" "${ruta}/${n_nombre}"
		else
			echo "${linea} no es un script"
		fi
	else
		echo "${linea} no es un archivo"
	fi
done < <(ls "${ruta}")
exit 0
