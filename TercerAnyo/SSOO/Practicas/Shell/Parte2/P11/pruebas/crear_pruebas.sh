
#!/bin/bash

#Ejecutables sin .sh
printf '#!/bin/bash\necho "Hola"\n' > bin/saludo
printf '#!/bin/bash\ndate\n' > bin/fecha

#Ejecutables que ya terminan en sh
printf '#!/bin/bash\nwhoami\n' > bin/quiensoy.sh
printf '#!/bin/bash\npwd\n' > bin/ruta.sh

#Sin .sh y no ejecutable
printf '#!/bin/bash\nls\n' > bin/listado

chmod u+x bin/saludo bin/fecha bin/quiensoy.sh bin/ruta.sh
chmod a-x bin/listado
