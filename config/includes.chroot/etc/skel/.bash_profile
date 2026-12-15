# Jean OS: on the first console, start the full-screen start page.
[ -f "$HOME/.profile" ] && . "$HOME/.profile"
if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
  startx /usr/local/bin/jean-os-session -- vt1 -keeptty -nolisten tcp >"$HOME/.jean-os-x.log" 2>&1
  clear
  echo "Jean OS: ecranul grafic nu a pornit. Fă o poză acestui ecran și trimite-o."
  echo
  tail -n 25 "$HOME/.jean-os-x.log"
  grep -E "\(EE\)" "$HOME/.local/share/xorg/Xorg.0.log" 2>/dev/null | tail -n 10
  echo
  echo "Scrie: startx /usr/local/bin/jean-os-session   pentru a încerca din nou."
fi
