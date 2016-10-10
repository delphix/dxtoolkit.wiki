# SYNOPSIS

    dx_get_jobs.pl [ -engine|d <delphix identifier> | -all ] 
                   [-jobref ref] 
                   [-st timestamp] 
                   [-et timestamp] 
                   [-state state] 
                   [-format csv|json ]  
                   [-outdir path]
                   [-help|? ] [ -debug ]

# DESCRIPTION

Get the list of jobs from Delphix Engine.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## Filters

Filter faults using one of the following filters

- **-state**
Job state - COMPLETED / FAILED / RUNNING / SUSPENDED / CANCELED
- **-jobref ref**
Job reference

# OPTIONS

- **-st timestamp**
Start time for faults list - default value is 7 days
- **-et timestamp**
End time for faults list 
- **-group group**
Database group Name
- **-dbname name**
Database Name
- **-host host**
Database host Name
- **-type type**
Type (dsource|vdb)
- **-dsource name**
Name of dSource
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
