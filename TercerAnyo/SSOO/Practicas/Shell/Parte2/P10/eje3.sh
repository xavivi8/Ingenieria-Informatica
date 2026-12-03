#!/bin/bash
# Autor: Francisco Javier Martin-Lunas Escobar
# Descripcion: buscar en todos los directorios del usuario que ejecuta el scpript que busque todos archivos core y los borre
core=0
rutas=$(find ~ -name core)

while IFS= read -r linea;do
	if [ -f "${linea} ];then
		rm "${linea}"
		core=$(( core+1 ))
	fi
done <<< "${rutas}"
echo "Archivos core borrados ${core}"
exit 0
