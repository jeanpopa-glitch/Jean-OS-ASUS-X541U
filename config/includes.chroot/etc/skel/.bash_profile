# Jean OS: on the first console, start the full-screen start page.
[ -f "$HOME/.profile" ] && . "$HOME/.profile"
if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
  exec startx /usr/local/bin/jean-os-session -- vt1 -keeptty -nolisten tcp >"$HOME/.jean-os-x.log" 2>&1
fi
