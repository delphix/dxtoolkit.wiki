# SYNOPSIS

    dx_get_js_containers.pl [ -engine|d <delphix identifier> | -all ] [-template_name template_name] [-container_name container_name] 
                           [ -format csv|json ]  [ --help|? ] [ -debug ]

# DESCRIPTION

Get the list of Jet Stream containers from Delphix Engine.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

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
