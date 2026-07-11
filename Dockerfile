FROM ubuntu:24.04

# 1. Ставим пакеты
RUN apt-get update && apt-get install -y \
    adduser \
    nano \
    file \
    findutils \
    grep \
    man-db \
    less \
    locales \
    sudo \
    && rm -rf /var/lib/apt/lists/*

# 2. Генерируем локаль
RUN locale-gen ru_RU.UTF-8

# 3. Фиксируем локаль в переменных
ENV LANG=ru_RU.UTF-8
ENV LC_ALL=ru_RU.UTF-8

# 4. Создаём пользователя и сразу добавляем его в группу sudo
RUN useradd -m -s /bin/bash stas \
    && usermod -aG sudo stas \
    && echo 'stas:IDDQD' | chpasswd

# 5. Рабочая папка и переключение на пользователя
WORKDIR /home/stas
USER stas
