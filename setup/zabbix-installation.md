# Zabbix Installation

Zabbix was deployed on the monitoring server using Docker Compose. The deployment consists of three containerized services:

- PostgreSQL
- Zabbix Server
- Zabbix Web Interface

## Create the Deployment Directory

```bash
mkdir -p ~/zabbix
cd ~/zabbix
```

Verify the current working directory.

```bash
pwd
```

## Create the Docker Compose Configuration

Create the Docker Compose configuration file.

```bash
nano docker-compose.yml
```

Copy the contents of [docker-compose.yml](docker-compose.yml) from the repository into the configuration file.

Save and close the file by pressing `Ctrl + O`, `Enter`, and `Ctrl + X`.

The configuration defines the container images, environment variables, persistent storage, networking, service dependencies, and port mappings.

## Deploy Zabbix

Start the containers using Docker Compose.

```bash
sudo docker compose up -d
```

Docker downloads the required images and starts the services defined in the configuration file.

## Verify the Deployment

Check the running containers.

```bash
sudo docker ps
```

Verify that the following containers are running:

- zabbix-db
- zabbix-server
- zabbix-web

## Access the Zabbix Web Interface

Access the Zabbix Web Interface through a web browser.

```text
http://192.168.211.156:8080
```

Replace the IP address with the IP address of your monitoring server if using a different environment.

The default login credentials are:

| Username | Password |
|---|---|
| Admin | zabbix |

Change the default password after the initial login.

![Zabbix Login Page](../screenshots/zabbix-login-page.png)

After authentication, the Zabbix Dashboard becomes accessible.

![Zabbix Dashboard](../screenshots/zabbix-dashboard.png)

## Result

Zabbix Server, PostgreSQL, and the Zabbix Web Interface were successfully deployed using Docker Compose. The deployment was verified by checking the running containers and accessing the Zabbix Dashboard.