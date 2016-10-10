# SYNOPSIS

    dx_ctl_snapshots.pl [ -engine|d <delphix identifier> | -all ] 
                        -action update | delete
                        [-retention days | policy | forever ]
                        [-snapshotname snapshotname]
                        [-group group_name | -name db_name | -host host_name | -type dsource|vdb ] 
                        [-startDate startDate]
                        [-endDate endDate]
                        [-skip]
                        [-help|? ] [ -debug ]

# DESCRIPTION

Get the information about databases capacity.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance
- **-action action**
Action to run for snapshot(s). Allowed values are:

    update - to change retention

    delete - to delete snapshot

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

- **-retention retention**
Set snapshot retention to a number of days. Allowed values:

    number - number of days, ex. 10

    policy - use Retention policy for snapshot

    forever - keep snapshot forever

- **-skip**
Skip confirmation of update or deletion
- **-timeflow a|c**
Display current fimeflow - c (default value), or display all timeflows
- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-nohead**
Turn off header output
