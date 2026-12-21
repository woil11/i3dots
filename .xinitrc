# Запуск PipeWire и сессионного менеджера
/usr/bin/pipewire &
/usr/bin/pipewire-pulse &
/usr/bin/wireplumber &

# Проверяем, есть ли в текущем ПК видюха от NVIDIA
if lspci | grep -iq nvidia; then
    # Мы дома или там, где есть NVIDIA -> врубаем compfy на полную со всеми эффектами
    compfy --dbus &
elif lspci | grep -iq "amd\|ati"; then
    # Мы на корыте с AMD -> запускаем compfy в легком режиме (или без него)
    compfy --backend xrender &
else
    # Мы на старом Intel-корыте -> лучше вообще не запускать композитор, чтобы не лагало
    echo "Интегрированная графика, пропускаем compfy ради производительности"
fi

