#!/bin/bash
if [ "$(id -u)" -ne 0 ]; then
    exec sudo -- "$0" "$@"
fi
CURR_TTY="/dev/tty1"
export TERM=linux
printf "\033c" > "$CURR_TTY"
sudo chmod 666 "$CURR_TTY"
dialog --clear
setfont /usr/share/consolefonts/Lat7-TerminusBold22x11.psf.gz
pgrep -f gptokeyb | sudo xargs kill -9 2>/dev/null
/opt/inttools/gptokeyb -1 "Change_Time.sh" -c "/opt/inttools/keys.gptk" > /dev/null 2>&1 &
BACKTITLE="Imposta Data e Ora"

ANNO=$(dialog --backtitle "$BACKTITLE" --title "[ ANNO ]" \
    --menu "Seleziona anno:" 15 40 6 \
    2024 "2024" 2025 "2025" 2026 "2026" 2027 "2027" 2028 "2028" 2029 "2029" \
    2>&1 > "$CURR_TTY")

MESE=$(dialog --backtitle "$BACKTITLE" --title "[ MESE ]" \
    --menu "Seleziona mese:" 18 40 12 \
    01 "Gennaio" 02 "Febbraio" 03 "Marzo" 04 "Aprile" \
    05 "Maggio" 06 "Giugno" 07 "Luglio" 08 "Agosto" \
    09 "Settembre" 10 "Ottobre" 11 "Novembre" 12 "Dicembre" \
    2>&1 > "$CURR_TTY")

GIORNO=$(dialog --backtitle "$BACKTITLE" --title "[ GIORNO ]" \
    --menu "Seleziona giorno:" 20 40 10 \
    01 "1" 02 "2" 03 "3" 04 "4" 05 "5" 06 "6" 07 "7" \
    08 "8" 09 "9" 10 "10" 11 "11" 12 "12" 13 "13" 14 "14" \
    15 "15" 16 "16" 17 "17" 18 "18" 19 "19" 20 "20" 21 "21" \
    22 "22" 23 "23" 24 "24" 25 "25" 26 "26" 27 "27" \
    28 "28" 29 "29" 30 "30" 31 "31" \
    2>&1 > "$CURR_TTY")

ORA=$(dialog --backtitle "$BACKTITLE" --title "[ ORA ]" \
    --menu "Seleziona ora:" 20 40 10 \
    00 "00:xx" 01 "01:xx" 02 "02:xx" 03 "03:xx" 04 "04:xx" \
    05 "05:xx" 06 "06:xx" 07 "07:xx" 08 "08:xx" 09 "09:xx" \
    10 "10:xx" 11 "11:xx" 12 "12:xx" 13 "13:xx" 14 "14:xx" \
    15 "15:xx" 16 "16:xx" 17 "17:xx" 18 "18:xx" 19 "19:xx" \
    20 "20:xx" 21 "21:xx" 22 "22:xx" 23 "23:xx" \
    2>&1 > "$CURR_TTY")

MINUTI=$(dialog --backtitle "$BACKTITLE" --title "[ MINUTI ]" \
    --menu "Seleziona minuti:" 20 40 10 \
    00 ":00" 05 ":05" 10 ":10" 15 ":15" 20 ":20" \
    25 ":25" 30 ":30" 35 ":35" 40 ":40" 45 ":45" \
    50 ":50" 55 ":55" \
    2>&1 > "$CURR_TTY")

timedatectl set-ntp false
date -s "$ANNO-$MESE-$GIORNO $ORA:$MINUTI:00"

dialog --backtitle "$BACKTITLE" --title "[ OK ]" \
    --msgbox "Data impostata a:\n$ANNO-$MESE-$GIORNO $ORA:$MINUTI" 8 40 > "$CURR_TTY"

pgrep -f gptokeyb | sudo xargs kill -9 2>/dev/null
killall emulationstation