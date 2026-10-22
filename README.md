# 🌱 Greenhouse IoT System

A simple, containerized system for monitoring and automating a greenhouse using Python, MQTT, Docker, and Node-RED.

- Collects sensor data (humidity, light, soil temp, water)
- Controls actuators (irrigation, lighting)
- Visual dashboard via Node-RED
- Easy to run with Docker Compose

## Quick Start

1. **Clone the repo:**
   ```bash
   git clone https://github.com/DahmenYassine/greenhouse
   cd greenhouse
   ```
2. **Start everything:**
   ```bash
   docker compose up --build -d
   ```
3. **Open the dashboard:**
   Visit [http://localhost:1880/ui/](http://localhost:1880/ui/)

---

## Main Components
- **Sensors:** Python scripts in `sensors/` (humidity, light, temp_soil, water)
- **Actuators:** Python scripts in `actuators/` (irrigation, lighting)
- **Controller:** `controller.py` (automation logic)
- **MQTT Broker:** Mosquitto (message passing)
- **Dashboard:** Node-RED (web UI)
- **Nginx:** Reverse proxy for dashboard

## Project Structure
- `sensors/` and `actuators/`: Python modules
- `controller.py`: Main logic
- `docker-compose.yml`: Service definitions
- `nodered/`, `nginx/`, `mosquitto/`: Configs

## Requirements
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (or Docker Engine + Compose)
- Git (to clone)
- Sensor/actuator hardware (optional for real data)

## Stopping & Logs
- Stop all: `docker compose down`
- View logs: `docker compose logs --tail=100`

## Troubleshooting
- If dashboard is empty, check Node-RED and Mosquitto logs.
- Make sure MQTT host is `mosquitto` in configs (not `localhost`).

## Contributing & License
- Contributions welcome!
- Add a license file if you plan to share.

---

For more details, see the comments in each file or the original full README.

## Features

- **Environmental monitoring:** Collects humidity, light, soil temperature, and water-related readings.
- **Automated control:** Runs controller logic and actuator modules for irrigation and lighting.
- **MQTT communication:** Uses Mosquitto as the message broker for communication between components.
- **Interactive dashboard:** Uses Node-RED Dashboard to visualize sensor data and present control interfaces.
- **Containerized deployment:** Uses Docker Compose to start and manage the application services.
- **Simplified user access:** Provides a dashboard entry point through Nginx without exposing the Node-RED editor to dashboard users.
- **Persistent configuration:** Keeps Node-RED flows and related configuration in the project directory.

## Architecture

The application is composed of Python modules, an MQTT broker, a Node-RED dashboard, and a reverse proxy.

```mermaid
flowchart TD
    Sensors["Python sensor modules"]
    Broker["Mosquitto MQTT broker"]
    Controller["Python controller"]
    Actuators["Python actuator modules"]
    NodeRED["Node-RED flows"]
    Dashboard["Web dashboard"]
    Nginx["Nginx reverse proxy"]

    Sensors -->|"Publish readings"| Broker
    Broker -->|"Sensor messages"| Controller
    Controller -->|"Control messages"| Broker
    Broker -->|"Commands"| Actuators
    Broker -->|"Sensor data"| NodeRED
    NodeRED --> Dashboard
    Nginx --> Dashboard
```

### How it works

1. The sensor modules collect environmental measurements.
2. Sensor readings are communicated through MQTT.
3. The controller processes relevant data and manages automation logic.
4. Actuator modules handle operations such as irrigation and lighting.
5. Node-RED receives MQTT messages and updates the dashboard.
6. Nginx provides the user-facing dashboard entry point.

The exact behavior depends on the Python implementation and the configured Node-RED flows.

## Technologies

| Technology | Purpose |
|---|---|
| Python | Sensor acquisition, control logic, and actuator handling |
| MQTT | Lightweight messaging between application components |
| Eclipse Mosquitto | MQTT message broker |
| Node-RED | Flow-based integration and dashboard logic |
| Node-RED Dashboard | Web interface for monitoring and controls |
| `node-red-contrib-ui-led` | LED-style dashboard indicators |
| Docker | Containerized application services |
| Docker Compose | Service orchestration |
| Nginx | Reverse proxy for dashboard access |

## Project Structure

```text
greenhouse/
├── actuators/
│   ├── irrigation.py
│   └── lighting.py
├── sensors/
│   ├── humidity.py
│   ├── light.py
│   ├── temp_soil.py
│   └── water.py
├── config.py
├── controller.py
├── docker-compose.yml
├── node-red-flow-serre.json
├── nodered/
│   ├── flows.json
│   ├── settings.js
│   └── package.json
├── nginx/
│   └── default.conf
└── mosquitto/
    └── mosquitto.conf
```

*Note: This tree illustrates the expected project layout. Adjust the listed filenames if your repository differs.*

### Directory and file descriptions

- `sensors/` — Python modules responsible for acquiring environmental readings.
- `actuators/` — Python modules responsible for controlling greenhouse equipment.
- `controller.py` — Main automation controller.
- `config.py` — Shared application configuration.
- `docker-compose.yml` — Defines and starts the application's containers.
- `node-red-flow-serre.json` — Node-RED flow export used to distribute or back up the dashboard flow.
- `nodered/flows.json` — Active flow file loaded by the Node-RED container.
- `nodered/settings.js` — Node-RED settings, including the active flow filename and editor access configuration.
- `nodered/package.json` — Node-RED dependencies, including additional dashboard nodes.
- `nginx/default.conf` — Nginx reverse-proxy configuration.
- `mosquitto/mosquitto.conf` — Mosquitto broker configuration.

## Requirements

Install the following software on the computer that will run the project:

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) on Windows, or Docker Engine with the Docker Compose plugin on Linux.
- Git, if cloning the repository.
- Compatible sensor and actuator hardware, if the Python modules interact with physical devices.

On Windows, make sure Docker Desktop is running before executing Docker Compose commands.

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/DahmenYassine/greenhouse
cd greenhouse
```

### 2. Review the configuration

Before starting the application, check the following files:

- `docker-compose.yml`
- `config.py`
- `mosquitto/mosquitto.conf`
- `nodered/settings.js`
- `nodered/package.json`
- `nginx/default.conf`

Verify that the required files and directories are present.

### 3. Build and start the services

From the project root, run:

```bash
docker compose up --build -d
```

Docker Compose builds the required images and starts the services defined in `docker-compose.yml`.

The `-d` option runs the containers in the background.

On the first launch, Docker may need to download base images and install dependencies, so startup can take a little longer.

## Running the Application

### Start the system

```bash
docker compose up -d
```

### Check running containers

```bash
docker compose ps
```

### View application logs

View the logs for all services:

```bash
docker compose logs --tail=100
```

View logs for a particular service:

```bash
docker compose logs --tail=100 nodered
docker compose logs --tail=100 mosquitto
```

Use the service names defined in `docker-compose.yml` if they differ from these examples.

### Restart a service

For example, to restart Node-RED:

```bash
docker compose restart nodered
```

To restart the entire application:

```bash
docker compose restart
```

## Accessing the Dashboard

Once the containers have started, open the dashboard URL configured by your Docker Compose and Nginx configuration.

For a local deployment using port `1880` as the published entry point, open:

**http://localhost:1880/ui/**

The dashboard is served by the classic `node-red-dashboard` package, which uses the `/ui/` path.

### Dashboard and editor access

The intended deployment exposes the dashboard to users while disabling the Node-RED editor through `nodered/settings.js`.

Nginx handles the user-facing route, while Node-RED runs internally in its container.

Disabling the editor is a deployment configuration choice, not a replacement for securing the rest of the application. Review published ports, network access, and authentication before exposing the system beyond the local computer.

## System Components

### 1. Sensors

The `sensors/` directory contains the modules that collect environmental data.

| Module | Purpose |
|---|---|
| `humidity` | Collects humidity readings |
| `light` | Collects light readings |
| `temp_soil` | Collects soil temperature readings |
| `water` | Handles water-related sensor readings |

Each module can be started individually using Python's module execution syntax:

```bash
python -m sensors.humidity
python -m sensors.light
python -m sensors.temp_soil
python -m sensors.water
```

These commands are useful for development and debugging outside Docker, provided the required Python dependencies and hardware are available.

### 2. Actuators

The `actuators/` directory contains the modules responsible for controlling greenhouse equipment.

| Module | Purpose |
|---|---|
| `irrigation` | Handles irrigation control |
| `lighting` | Handles lighting control |

The modules communicate with the rest of the application according to the project's configured control logic and messaging protocol.

### 3. Controller

`controller.py` coordinates the automation logic.

Its role is to process relevant sensor information and determine the appropriate actions according to the project's configured rules.

The controller and actuator behavior should be reviewed in their respective source files before changing automation thresholds or operating conditions.

### 4. MQTT broker

Mosquitto acts as the central messaging service.

MQTT allows components to exchange messages without needing direct connections to every other component.

Within the Docker Compose network, services must communicate using their Docker service names.

For example, the Node-RED MQTT connection must use:

| Setting | Value |
|---|---|
| Broker host | `mosquitto` |
| Broker port | `1883` |

**Important:** `localhost` inside the Node-RED container refers to the Node-RED container itself, not the Mosquitto container. Using `localhost:1883` for this connection prevents Node-RED from reaching the separate broker container.

The Python components must also use the correct broker address for their execution environment. When running inside the same Docker Compose network, the hostname is `mosquitto`.

### 5. Node-RED dashboard

Node-RED connects to the MQTT broker, processes incoming messages through flows, and presents information through dashboard widgets.

The project uses:

- `node-red-dashboard` for the dashboard interface.
- `node-red-contrib-ui-led` for LED-style indicators.
- `nodered/flows.json` as the active flow file.
- `nodered/settings.js` for Node-RED runtime settings.
- `nodered/package.json` for the required Node-RED packages.

The dashboard is available at `/ui/`.

The exported `node-red-flow-serre.json` file can be retained as a backup or used to distribute the flow, but the file configured as the active flow in `settings.js` is the one Node-RED loads when it starts.

### 6. Nginx

Nginx acts as the reverse proxy for dashboard access.

Its configuration in `nginx/default.conf` determines how requests from the user's browser are forwarded to the dashboard.

Review this file and `docker-compose.yml` together when changing published ports or the dashboard URL.

## Configuration

### MQTT configuration

When configuring MQTT connections, distinguish between connections made inside Docker and connections made from the host computer.

| Where the client runs | Broker hostname |
|---|---|
| Inside the Docker Compose network | `mosquitto` |
| On the host computer | `localhost`, if port `1883` is published |

The host-side example assumes that Docker Compose publishes the broker port to the host.

### Node-RED flow changes

To safely update the active flow file, stop Node-RED before editing it.

1. Stop the Node-RED container:

   ```bash
   docker compose stop nodered
   ```

2. Edit `nodered/flows.json`.

3. Start Node-RED again:

   ```bash
   docker compose start nodered
   ```

Stopping Node-RED first helps prevent the running instance from overwriting direct edits when it shuts down.

If you modify the exported flow instead, make sure the updated flow is imported or copied into the active flow file before restarting.

### Installing Node-RED dependencies

When adding or changing Node-RED packages, update `nodered/package.json` and follow the project's container build and dependency installation setup.

If the dependency installation occurs during image construction, rebuild the relevant service:

```bash
docker compose up --build -d nodered
```

Ordinary changes to a mounted `flows.json` file do not normally require rebuilding the image.

## Troubleshooting

### Dashboard opens but displays no sensor readings

First, check whether Node-RED can connect to Mosquitto:

```bash
docker compose logs --tail=100 nodered
```

Look for MQTT connection errors.

If the logs show:

```text
Connection failed to broker: mqtt://localhost:1883
```

check the MQTT broker configuration in `nodered/flows.json`.

The broker host should be `mosquitto` when Node-RED and Mosquitto run as separate services on the same Docker Compose network.

Restart Node-RED after correcting the configuration.

Next, check the broker logs:

```bash
docker compose logs --tail=100 mosquitto
```

If the connection succeeds but readings remain missing, verify that the Python sensor modules are running, publishing messages, and using the same MQTT topics and message formats expected by the Node-RED flow.

### Node-RED cannot connect to the broker

Check that:

1. The Mosquitto container is running.
2. Node-RED and Mosquitto share a Docker network.
3. The broker hostname is `mosquitto`, not `localhost`, inside Node-RED.
4. The configured port is `1883`.
5. Mosquitto's configuration permits the intended client connections.

### Dashboard is unavailable

Check the container status:

```bash
docker compose ps
```

Inspect the logs for Node-RED and Nginx:

```bash
docker compose logs --tail=100 nodered
docker compose logs --tail=100 nginx
```

Verify that the published port and Nginx proxy configuration match the URL being opened.

### Changes to the flow do not appear

Confirm that you edited `nodered/flows.json`, which is the active flow file, rather than only editing `node-red-flow-serre.json`.

Stop Node-RED before making direct changes to the active flow file, then start it again.

### Python modules do not start

Inspect the relevant service logs and check that:

- The module path is correct.
- Python dependencies are installed.
- Required environment variables are configured.
- The module can access its required hardware and services.
- The module uses the correct MQTT broker hostname for its execution environment.

## Stopping the Application

Stop the containers without deleting their configuration or stored data:

```bash
docker compose down
```

To start them again later:

```bash
docker compose up -d
```

To rebuild the images and start the application again:

```bash
docker compose up --build -d
```

Be careful with commands that remove Docker volumes, as volumes may contain persistent application data.