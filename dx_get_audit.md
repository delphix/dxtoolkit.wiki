# SYNOPSIS

    dx_get_audit.pl [-engine|d <delphix identifier> | -all ] 
                    [-st timestamp] 
                    [-et timestamp] 
                    [-state state] 
                    [-type type] 
                    [-username username]
                    [-format csv|json ]  
                    [-outdir path]
                    [ --help|? ] [ -debug ]

# DESCRIPTION

Get the list of actions from Delphix Engine.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## Filters

Filter faults using one of the following filters

- **-state**
Action state - COMPLETED / WAITING / FAILED
- **-type**
Action type ex. HOST\_UPDATE, SOURCES\_DISABLE, etc,
- **-username**
Display only action performed by user

# OPTIONS

- **-st timestamp**
Start time for faults list - default value is 7 days
- **-et timestamp**
End time for faults list 
- **-format**                                                                                                                                            
Display output in csv or json format
If not specified pretty formatting is used.
- **-outdir path**                                                                                                                                            
Write output into a directory specified by path.
Files names will include a timestamp and type name
- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-nohead**
Turn off header output
