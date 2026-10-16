@echo off

cd /d "%~dp0"

start "Humidity Sensor" cmd /k "python -m sensors.humidity"
start "Light Sensor" cmd /k "python -m sensors.light"
start "Soil Temperature Sensor" cmd /k "python -m sensors.temp_soil"
start "Water Sensor" cmd /k "python -m sensors.water"
start "Irrigation Actuator" cmd /k "python -m actuators.irrigation"
start "Lighting Actuator" cmd /k "python -m actuators.lighting"
start "Controller" cmd /k "python -m controller"
start "Node Red" cmd /k "node-red"

exit
