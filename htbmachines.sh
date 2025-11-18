#!/bin/bash

#Colours
greenColour="\e[0;32m\033[1m"
endColour="\033[0m\e[0m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"


function ctrl_c(){
echo -e "\n\n${redColour}[!]${endColour}${purpleColour} Saliendo...\n${endColour}"
tput cnorm; exit 1
}
# Ctrl_C

trap ctrl_c INT

# Variables universales

main_url="https://htbmachines.github.io/bundle.js"

function helpPanel(){

  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Uso:${endColour}"
  echo -e "\n${purpleColour}u)${endColour}${grayColour} Descargar o actualizar archivos necesarios${endColour}"
  echo -e "\n${purpleColour}m)${endColour}${grayColour} Buscar por un nombre de maquina${endColour}"
  echo -e "\n${purpleColour}i)${endColour}${grayColour} Buscar por un direccción ip${endColour}"
  echo -e "\n${purpleColour}d)${endColour}${grayColour} Buscar por dificultad de máquinas ${endColour}"
  echo -e "\n${purpleColour}o)${endColour}${grayColour} Buscar por sistema operativo ${endColour}"
  echo -e "\n${purpleColour}s)${endColour}${grayColour} Buscar por Skill ${endColour}"
  echo -e "\n${purpleColour}y)${endColour}${grayColour} Obtener link de la resolucón de la máquina${endColour}"
  echo -e "\n${purpleColour}h)${endColour}${grayColour} Mostrar panel de ayuda${endColour}"

}

function updateFiles(){
if [ ! -f bundle.js ]; then
  tput civis
  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Descargando archivos necesarios...${endColour}"
  curl -s $main_url > bundle.js
  js-beautify bundle.js | sponge bundle.js
  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Todos los archivos han sido descargados${endColour}"
  tput cnorm
else
  tput civis
  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Comprobando si hay actualizaciones...${endColour}"
  sleep 1
  curl -s $main_url > bundle_temp.js
  js-beautify bundle_temp.js | sponge bundle_temp.js
  md5sum_temp_value=$(md5sum bundle_temp.js | awk '{print $1}')
  md5sum_original_value=$(md5sum bundle.js | awk '{print $1}')
  tput cnorm
  if [ "$md5sum_temp_value" == "$md5sum_original_value" ]; then

  echo -e "\n${yellowColour}[+]${endColour}${grayColour} No hay actualizaiones${endColour}\n"
  rm bundle_temp.js
  else
  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Los archivos se han actualizado${endColour}\n"
  rm bundle.js
  mv bundle_temp.js bundle.js
  fi
fi
}

function searchMachine(){
  machineName="$1"

  machineName_checker="$(cat bundle.js | awk "/name: \"$machineName\"/,/resuelta:/" | grep -vE "id:|sku:|resuelta" | tr -d '"' | tr -d ',' | sed 's/^ *//')"

if [ "$machineName_checker" ]; then 
  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Listando las propiedades de la máquina${endColour}${redColour} ${machineName}${endColour}${grayColour}:${endColour}\n"

  cat bundle.js | awk "/name: \"$machineName\"/,/resuelta:/" | grep -vE "id:|sku:|resuelta" | tr -d '"' | tr -d ',' | sed 's/^ *//'
else 

  echo -e "\n${redColour}[!] La máquina proporcionada no existe${endColour}\n"

fi

}

function searchIP(){

  ipAddress="$1"
 
  machineName="$(cat bundle.js | grep "ip: \"$ipAddress\"" -B 3 | grep "name: " | awk 'NF{print $NF}' | tr -d '"' | tr -d ',')"

if [ "$machineName" ]; then
  echo -e "\n${yellowColour}[+]${endColour}${grayColour} La máquina correspondiente para la IP${endColour}${blueColour} $ipAddress${endColour} ${grayColour}es:${endColour} ${redColour}$machineName${endColour}\n"
else 

  echo -e "\n${redColour}[!] La dirección IP proporcionada no existe${endColour}\n"

fi

}

function getYoutubelink(){

  machineName="$1"

  youtubeLink="$(cat bundle.js | awk "/name: \"$machineName\"/,/resuelta:/" | grep -vE "id:|sku:|resuelta" | tr -d '"' | tr -d ',' | sed 's/^ *//' | grep "youtube" | awk 'NF{print $NF}')"

if [ "$youtubeLink" ]; then
echo -e "\n${yellowColour}[+]${endColour} ${grayColour}El link de la máquina${endColour}${redColour} $machineName${endColour} ${grayColour}es${endColour} ${blueColour}$youtubeLink${endColour}\n"

else
  echo -e "\n${redColour}[!] La máquina proporcionada no existe${endColour}\n"

fi

}

function getDifficultyMachine(){

  difficulty="$1"

  results_check="$(cat bundle.js | grep "dificultad: \"$difficulty\"" -B 5 | grep "name" | awk 'NF{print $NF}'| tr -d '"' | tr -d ',' | column)"


if [ "$results_check" ] && [ $difficulty == Fácil ]; then

  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Las maquinas de dificultad${endColour} ${greenColour}$difficulty${endColour} ${grayColour}son:${endColour}\n\n${grayColour}$results_check${endColour}\n"

elif [ "$results_check" ] && [ $difficulty == Media ]; then

echo -e "\n${yellowColour}[+]${endColour}${grayColour} Las maquinas de dificultad${endColour} ${blueColour}$difficulty${endColour} ${grayColour}son:${endColour}\n\n${grayColour}$results_check${endColour}\n"

elif [ "$results_check" ] && [ $difficulty == Difícil ]; then

  echo -e "\n${yellowColour}[+]${endColour}${grayColour} Las maquinas de dificultad${endColour} ${yellowColour}$difficulty${endColour} ${grayColour}son:${endColour}\n\n${grayColour}$results_check${endColour}\n"

elif  [ "$results_check" ] && [ $difficulty == Insane ]; then

echo -e "\n${yellowColour}[+]${endColour}${grayColour} Las maquinas de dificultad${endColour} ${redColour}$difficulty${endColour} ${grayColour}son:${endColour}\n\n${grayColour}$results_check${endColour}\n"

else

echo -e "\n${redColour}[!] La dificultad proporcionada no existe${endColour}\n"

fi
}

function getOSMachine(){

  os="$1"

  os_results="$(cat bundle.js | grep "so: \"$os\"" -B 5 | grep "name: " | awk 'NF{print $NF}'| tr -d '"' | tr -d ',' | column)"

if [ "$os_results" ]; then

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Mostrando las maquinas cuyo sistema operativo es:${endColour} ${blueColour}$os${endColour}\n\n${grayColour}$os_results${endColour}\n"
  
else

  echo -e "\n${redColour}[!] El sistema operativo no existe${endColour}\n"

fi

}

function getOSDifficulty(){

  difficulty="$1"
  os="$2"

  check_results="$(cat bundle.js | grep "so: \"$os\"" -C 4 | grep "dificultad: \"$difficulty\"" -B 5 | grep "name: " | awk 'NF{print $NF}'| tr -d '"' | tr -d ',' | column)"


  if [ "$check_results" ]; then
    echo -e "\n${yellowColour}[+]${endColour}${grayColour} Los resultados para la dificultad${endColour}${redColour} $difficulty${endColour}${grayColour} en sistemas operativos${endColour}${blueColour} $os${endColour} ${grayColour}son:${endCOlour}\n"

cat bundle.js | grep "so: \"$os\"" -C 4 | grep "dificultad: \"$difficulty\"" -B 5 | grep "name: " | awk 'NF{print $NF}'| tr -d '"' | tr -d ',' | column

  else
    echo -e "\n${redColour}[!]Se ha indicado una dificultad o sistema operativo incorrecto${endColour}\n"
  fi

}

function getSkill(){

  skill="$1"

  check_skill="$(cat bundle.js | grep "skills: " -B 6 | grep "$skill" -i  -B 6 | grep "name: " | awk 'NF{print $NF}' | tr -d '"' | tr -d ',' | column)"

if [ "$check_skill" ]; then

  echo -e "\n${yellowColour}[+]${endColour}${grayColour} A continuación se representan las máquinas que contengan la tecnica${endColour}${blueColour} $skill${endColour}${grayColour}:\n\n$check_skill${endColour}\n"

else

  echo -e "\n${redColour}[!] No se ha encontrado ninguna máquina con la skill indicada${endColour}"

fi

}

# Indicadores
declare -i parameter_counter=0

# Chivatos
declare -i chivato_difficulty=0
declare -i chivato_os=0

while getopts "m:ui:y:d:o:s:h" arg; do 
  case $arg in
    m) machineName="$OPTARG"; let parameter_counter+=1;;
    u) let parameter_counter+=2;;
    i) ipAddress="$OPTARG"; let parameter_counter+=3;;
    y) machineName="$OPTARG"; let parameter_counter+=4;;
    d) difficulty="$OPTARG"; chivato_difficulty=1; let parameter_counter+=5;;
    o) os="$OPTARG"; chivato_os=1; let parameter_counter+=6;;
    s) skill="$OPTARG"; let parameter_counter+=7;;
    h) ;;
  esac
done

if  [ $parameter_counter -eq 1 ];then
  searchMachine $machineName
elif [ $parameter_counter -eq 2 ]; then 
  updateFiles
elif [ $parameter_counter -eq 3 ]; then 
  searchIP $ipAddress
elif [ $parameter_counter -eq 4 ]; then 
  getYoutubelink $machineName
elif [ $parameter_counter -eq 5 ]; then
  getDifficultyMachine $difficulty
elif [ $parameter_counter -eq 6 ]; then 
  getOSMachine $os
elif [ $parameter_counter -eq 7 ]; then
  getSkill "$skill"
elif [ $chivato_difficulty -eq 1  ] && [ $chivato_os -eq 1 ]; then
  getOSDifficulty $difficulty $os
else
  helpPanel
fi
