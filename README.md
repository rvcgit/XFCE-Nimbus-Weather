# Nimbus Climate for the XFCE panel

## Purpose
There is a ready made weather-plugin available for the xfce-panel. But this is shade different from the standard weather data.

Here the `weather_air_engine.py` is the python script that runs seperately irrespective of the desktop environment. It just dumps the json output running periodically at 15 min interval through a simple `xfce-nimbus.sh` script. The json is read from `$HOME/.local/share/nimbuscore-weather/weather_snapshot.json`
No need to select or edit location; the weather engine auto detects location and gives a versatile output.


## How the weather widget works
1. Clone the repo
    ```bash
        git clone https://github.com/rvcgit/XFCE-Nimbus-Weather ~/
    ```
    Place the files in your path [ i have used `$HOME/.bin/` ]
    ```bash
        mkdir -p ~/.bin
        cd ~/XFCE-Nimbus-Weather
        cp weather_air_engine.py ~/.bin
        cp xfce-nimbus.sh ~/.bin
        cp nimbus_start.sh ~/.bin
        cd ~/.bin
        chmod a+x weather_air_engine.py
        chmod a+x xfce-nimbus.sh
        chmod a+x nimbus_start.sh
  
   ```
    - `weather_air_engine.py` — Fetches weather data and writes the consolidated "weather_snapshot.json".
    - `nimbus_start.sh` — Starts the 15-minute refresh loop. Configure it under XFCE Sessions and Startup.
    - `xfce-nimbus.sh` — An XFCE-specific Genmon adapter that reads the snapshot and supplies weather information and display details as a tooltip when hovering over the panel.
    
2. Right click on the xfce4-panel
3. Select Panel > Add new Items 
4. Select Generic Monitor
5. Keep label blank
6. The weather shown in the panel is generated via the `xfce4-genmon-plugin` which is edited with a command to read data from the json dump.
7. If there is no internet connectivity and/or if the 'weather_snapsot.json' is empty, the plugin with display text `Nimbus`.
8. Once connectivity is established; weather automatically populates to display the temperature along with its relative icon.
9. On hover; the widget will display 
   `the apparent temperature`
   `wind statistics with speed in m/s along with directions`
   `AQI [ Air Quality Index ] with short description`
   `3 days forecast with max/min temperatures with related weather icons`
10. Finally on xfce startup, [ via Sessions and Startup in XFCE Settings Manager ], add the initial start script
    ```bash
        $HOME/.bin/nimbus_start.sh
    ```
   
## Dependencies
This weather engine, being a python file needs `python3` and its module `requests`
For the weather_icon display `JetBrainsMono Nerd Font` family
XFCE desktop
xfce4-genmon-plugin

## Conclusion 
Finally i wish to conclude that with a python engine running irrespective of the desktop or window manager environment, the output becomes versatile to be used to pipe or display weather data as listed below [tested in linux, bsd, illumos]
This script can be used to pipe into a dzenbar, display as a conky, jwm bar [ via editing jwmrc/swallow ], gnome-panel via gnome shell extensions, xfce4-panel. T
here is the link for gnome-shell-extension [NimbusClimate-Gnome](https://github.com/rvcgit/NimbusClimate-Gnome)
and its use as a rainmeter skin which can be found at [NimbusCore-Weather](https://github.com/rvcgit/NimbusCore-Weather)

## Screenshots

### Nimbus Climate – Linux host and OmniTribblix guest
![Nimbus Climate on Manjaro and OmniTribblix](screenshots/XFCE4_panels_on_Linux_Host_and_Tribblix_guest.png)

Nimbus Climate running on the Linux host XFCE desktop and inside an OmniTribblix XFCE 4.18 virtual machine using QEMU/KVM. Both running XFCE-Nimbus Climate


