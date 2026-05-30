#!/bin/bash
if [[ $# -lt 1 || $# -gt 2 ]]; then
	echo "Greska, nije upisan jedan ili 2  argument"
	exit 1
fi

poruka=$1
zastavice=("-b" "-d" "-g" "-p" "-s" "-t" "-w" "-y")

#!/bin/bash

if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo "Greška: upisi  1 ili 2 argumenta!"
    exit 1
fi

poruka=$1
zastavice=("-b" "-d" "-g" "-p" "-s" "-t" "-w" "-y")

if [[ $# -eq 2 ]]; then
    zastavica=$2
    ispravna=false
    for i in "${zastavice[@]}"; do
        if [[ "$zastavica" == "$i" ]]; then
            ispravna=true
            break
        fi
    done

    if [[ "$ispravna" == false ]]; then
        echo "Greška: neispravna zastavica '$zastavica'!"
        exit 1
    fi

    cowsay "$zastavica" "$poruka"
else
    cowsay "$poruka"
fi
