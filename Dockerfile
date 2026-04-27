# 1. Use the official Arch Linux image
FROM archlinux:latest

# 2. Update the package database and install Python
# Arch uses 'pacman'. The '--noconfirm' flag prevents it from pausing to ask "Are you sure? Y/N"
RUN pacman -Syu --noconfirm python

# 3. Set the working directory
WORKDIR /app

# 4. Copy your files
COPY . /app

# 5. Start the web server
# Note: On Arch Linux, the command is 'python', not 'python3'
CMD python -m http.server ${PORT:-8080}
