# SYNOPSIS

    dx_ctl_hooks.pl [ -engine|d <delphix identifier> | -all ]  
                    [ -name hook_name ] 
                    [ -dbname dbname | -group group | -host host | -type type ]
                    [ -importHook ]
                    [ -updateHook ]
                    [ -importHookScript filename ]
                    [ -importDBHooks ]
                    [ -indir dir ]
                    [ -filename filename ]

# DESCRIPTION

Import operation template into engine.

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

- **-importHook**                                                                                                                                            
Import operation template from file or directory
- **-updateHook**                                                                                                                                            
Update operation template from file or directory
- **-importDBHooks**                                                                                                                                            
Import database hooks from file or directory
- **-importHookScript filename**   
Import script body from filename into operation template 
- **-filename name**                                                                                                                                            
Location of file with operation template
- **-indir dir**                                                                                                                                            
Location of directory with operation templates files
- **-format**                                                                                                                                            
Display output in csv or json format
If not specified pretty formatting is used.
- **-help**          
Print this screen
- **-debug**
Turn on debugging
