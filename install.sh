#!/bin/sh

# Fastfetch Installer for Debian/Ubuntu (amd64)
# Этот скрипт скачивает, устанавливает и настраивает fastfetch,
# создавая скрипт-обертку для удаления цветовых кодов из вывода.

wget https://github.com/fastfetch-cli/fastfetch/releases/download/2.50.1/fastfetch-linux-amd64.deb && sudo dpkg -i fastfetch-linux-amd64.deb && sudo apt-get install -f -y && printf '%s\n' '#!/bin/sh' "/usr/bin/fastfetch | sed 's/\x1b\[[0-9;?]*[a-zA-Z]//g'" | sudo tee /usr/local/bin/fastfetch > /dev/null && sudo chmod +x /usr/local/bin/fastfetch && rm fastfetch-linux-amd64.deb && 
echo "✅ Fastfetch установлен и настроен успешно!"
echo "Просто введите 'fastfetch' для запуска."
