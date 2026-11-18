set shell := ["bash", "-uc"]

python := "python3.12"
port := "9876"
web_host := "root@5.161.251.193"
remote_consoledata := "/home/mariover/ConsoleData"

# List available recipes
default:
    @just --list

# Install python dependencies
install:
    {{python}} -m pip install -r requirements.txt --break-system-packages

# Update NintendoClients to the latest master (run `just generate` afterwards)
update-nintendoclients:
    {{python}} -m pip install --force-reinstall --no-deps --break-system-packages \
        git+https://github.com/kinnay/NintendoClients@master#egg=nintendoclients

# Generate console data (run after obtaining console data or updating NintendoClients)
generate_config:
    {{python}} generate_console_data.py

# Generate cert.pem and pkey.pem from the console data
certs:
    {{python}} get_cert.py

# Start the webserver (pass a port to override: just start 1234)
start port=port:
    uvicorn mariover:app --host 0.0.0.0 --port {{port}}

# Build and run the project in Docker
docker-test:
    docker build -t mariover .
    docker run --rm -it -p 9876:9876 mariover

# Rsync the console data to the webserver
rsync:
    rsync -avz --delete --info=progress2 --exclude '.DS_Store' \
        ./ConsoleData/ {{web_host}}:{{remote_consoledata}}/
