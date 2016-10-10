# SYNOPSIS

    dx_remove_db.pl [ -engine|d <delphix identifier> | -all ] < -group group_name | -name db_name | -host host_name | -type dsource|vdb > 
    [-force] [-skip] [ --help|? ] [ -debug ] [-parallel p]

# DESCRIPTION

Delete all database(s) selected by filter on selected engine(s)

# ARGUMENTS

## Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## Filters

- **-group**
Group Name
- **-name**
Database Name
- **-host**
Host Name
- **-type**
Type (dsource|vdb)

# OPTIONS

- **-skip**
Skip confirmation
- **-force**
Force mode
- **-help**          
Print this screen
- **-debug**
Turn on debugging
