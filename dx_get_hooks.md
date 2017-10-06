# SYNOPSIS

    dx_get_hooks    [ -engine|d <delphix identifier> | -all ] [ -configfile file ]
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
- **-configfile file**
Location of the configuration file.
A config file search order is as follow:
- configfile parameter
- DXTOOLKIT\_CONF variable
- dxtools.conf from dxtoolkit location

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

# EXAMPLES

Export all operation templates from Delphix Engine

    dx_get_hooks -d Landshark5 -exportHook -outdir /tmp/a/
    Exporting operation template los into /tmp/a/after_refresh.opertemp
    Exporting operation template test1 into /tmp/a/test1.opertemp

Export database hooks from all databases from group Analytics

    dx_get_hooks -d Landshark5 -exportDBHooks -outdir /tmp/a -group Analytics
    Exporting database demo hooks into  /tmp/a/demo.dbhooks
    Exporting database test1 hooks into  /tmp/a/test1.dbhooks
    Exporting database testdx hooks into  /tmp/a/testdx.dbhooks
    Exporting database testjs hooks into  /tmp/a/testjs.dbhooks
    Exporting database tftest hooks into  /tmp/a/tftest.dbhooks

Export operation template script 

    dx_get_hooks -d Landshark5 -name test1 -exportHookScript /tmp/test1.sh
    Exporting template into file /tmp/test1.sh
