#!/bin/bash
#Autor: Francisco Javier Martin-Lunas Escobar
#Descripcion: Script que unifica toso los nombres de archivo de forma que todos terminen en .sh
ruta="pruebas/bin"
while IFS= read -r linea;do
	if [ -f  "${ruta}/${linea}" ];then
		echo "======================================"
		read -r primera < "${ruta}/${linea}"
		if [[ "${primera}" == "#!/"* ]];then
			echo "El archivo ${linea} es un script, procedemos a analizarlo"
			if [[ "${linea}" == *"."* ]];then
				if [[ "${linea##*.}" == "sh" ]];then
					echo "El archivo ${linea} ya contiene .sh no lo cambiamos"
				elif [[ "${linea##*.}" == "exe" ]] && [ ! -e "${ruta}/${linea%.exe}.sh" ];then
					echo "El archivo ${linea} termina en .exe, procedemos a cambiar su extension a .sh"
					mv "${ruta}/${linea}" "${ruta}/${linea%.exe}.sh"
				else
					echo "El archivo es un ejecutable sin extension .sh o .exe, no lo tocamos"
				fi
			else
				if [ ! -e "${ruta}/${linea}.sh" ];then
					echo "Es un ejecutabla sin extension, procedemos a ponerle .sh"
					mv "${ruta}/${linea}" "${ruta}/${linea}.sh"
				fi
			fi
		else
			echo "El archivo ${linea} no es un script, lo ignoramos"
		fi
	fi
done < <(ls "${ruta}")
exit 0
