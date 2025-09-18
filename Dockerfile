FROM ubuntu:22.04

# Atualizar pacotes e instalar dependências
RUN apt-get update && apt-get install -y \
    software-properties-common \
    ffmpeg \
    curl \
    ca-certificates \
    libxcb-shm0 \
    libxcb-xinerama0 \
    libxcomposite1 \
    libxfixes3 \
    libxcursor1 \
    libqt5widgets5 \
    libqt5gui5 \
    libqt5core5a \
    libx11-xcb1 \
    libx11-dev \
    xvfb \
    git \
    cmake \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Clonar e compilar o plugin WebSocket
RUN git clone --branch master https://github.com/obsproject/obs-websocket.git /obs-websocket && \
    cd /obs-websocket && \
    mkdir build && \
    cd build && \
    cmake .. && \
    make && \
    make install

# Criar diretório de configuração do OBS
RUN mkdir -p /config/obs-studio

# Definir o diretório de configuração
ENV OBS_WS_PORT=4455
ENV DISPLAY=:99

# Comando para iniciar o servidor X virtual e OBS
CMD Xvfb :99 -screen 0 1920x1080x24 & obs --disable-shutdown-checker --minimize-to-tray
