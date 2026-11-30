# Use the latest Alpine base image
FROM alpine:latest

# Install dependencies and WebHTTrack (GUI version)
RUN apk add --no-cache \
    bash \
    wget \
    xvfb \
    x11vnc \
    xterm \
    fluxbox \
    py3-websockify \
    net-tools \
    httrack \
    autocutsel \
    xfce4-clipman

# Install noVNC (web-based VNC client)
RUN wget -qO- https://github.com/novnc/noVNC/archive/v1.2.0.tar.gz | tar xz -C /opt && \
    mv /opt/noVNC-1.2.0 /opt/novnc && \
    ln -s /opt/novnc/vnc_lite.html /opt/novnc/index.html

# Expose the noVNC port
EXPOSE 5800

# Start script to launch WebHTTrack and noVNC
COPY start.sh /start.sh
RUN chmod +x /start.sh

# Set the working directory
WORKDIR /root

# Command to run the start script
CMD ["/start.sh"]
