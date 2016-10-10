# SYNOPSIS

    dx_get_snapshots.pl [ -engine|d <delphix identifier> | -all ] [ -group group_name | -name db_name | -host host_name | -type dsource|vdb ] 
                        [-timeloc t|l] 
                        [-startDate startDate]
                        [-endDate endDate]
                        [-snapshotname snapshotname]
                        [-format csv|json ]  
                        [-help|? ] [ -debug ]

# DESCRIPTION

Get the information about databases capacity.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## Filters

Filter databases using one of the following filters

- **-group**
Group Name
- **-name**
Database Name
- **-host**
Host Name
- **-type**
Type (dsource|vdb)
- **-startDate startDate**
Display snapshot created after startDate
- **-endDate endDate**
Display snapshot created before endDate
- **-snapshotname snapshotname**
Display snapshot with particular snapshot name

# OPTIONS

- **-timeloc t|l**
Display snapshot range using a time stamps or location (ex. SCN)
- **-timeflow a|c**
Display current fimeflow - c (default value), or display all timeflows
- **-details**
Display more details about snapshot - version and retention time in days
- **-format**                                                                                                                                            
Display output in csv or json format
If not specified pretty formatting is used.
- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-nohead**
Turn off header output
