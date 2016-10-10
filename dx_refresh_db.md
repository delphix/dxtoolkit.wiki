# SYNOPSIS

    dx_refresh_db.pl [ -engine|d <delphix identifier> | -all ] < -group group_name | -name db_name | -host host_name | -type dsource|vdb > 
    [-timestamp timestamp] [ --help|? ] [ -debug ] [-parallel p]

# DESCRIPTION

Refresh database(s) selected by filter on selected engine(s) to the specified point in time.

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
- **-dsource dsourcename**
Dsource name

# OPTIONS

- **-timestamp**
Time stamp for export format (YYYY-MM-DD HH24:MI:SS in VBD timezone) or LATEST\_POINT or LATEST\_SNAPSHOT or bookmark name
Default is LATEST\_SNAPSHOT
- **-location**
Point in time defined by SCN for Oracle and LSN for MS SQL 
- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-parallel maxjob**
Run action on all targets in parallel. Limit number of jobs to maxjob.
