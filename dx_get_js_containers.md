# SYNOPSIS

    dx_get_js_containers [ -engine|d <delphix identifier> | -all ] [ -configfile file ][-template_name template_name] [-container_name container_name] 
                           [ -format csv|json ]  [ --help|? ] [ -debug ]

# DESCRIPTION

Get the list of Jet Stream containers from Delphix Engine.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance
- **-configfile file**
Location of the configuration file.
A config file search order is as follow:
- configfile parameter
- DXTOOLKIT\_CONF variable
- dxtools.conf from dxtoolkit location

## Options

- **-template\_name template\_name**
Display containers using template\_name
- **-container\_name container\_name**
Display container using container\_name

# OPTIONS

- **-format**                                                                                                                                            
Display output in csv or json format
If not specified pretty formatting is used.
- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-nohead**
Turn off header output

# EXAMPLES

List all containers

    dx_get_js_containers -d Landshark5

    Appliance            Container name       Template name        Active branch
    -------------------- -------------------- -------------------- --------------------
    Landshark5           cont                 test                 default
