# SYNOPSIS

    dx_get_hooks.pl [ -engine|d <delphix identifier> | -all ] 
                    [ -name hook_name ] 
                    [ -dbname dbname | -group group | -host host | -type type ]
                    [ -outdir dir]
                    [ -exportHook ]
                    [ -exportHookScript filename]
                    [ -exportDBHooks ]
                    [ -format csv|json ]  
                    [ -help|? ] 
                    [ -debug ] 

# DESCRIPTION

List or export operation templates from engine. If no operation template name is specified all templates will be processed.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## Filters

- **-name**
Operation Template name
- **-group**
Group Name
- **-dbname**
Database Name
- **-host**
Host Name
- **-type**
Type (dsource|vdb)

# OPTIONS

- **-exportHook**                                                                                                                                            
Export operation template into JSON file in outdir directory
- **-exportDBHooks**                                                                                                                                            
Export database (specified by database filters) hooks into a outdir directory
- **-exportHookScript filename**                                                                                                                                            
Export operation template script into a specified filename
- **-outdir**                                                                                                                                            
Location of exported operation templates files
- **-format**                                                                                                                                            
Display output in csv or json format
If not specified pretty formatting is used.
- **-help**          
Print this screen
- **-debug**
Turn on debugging
