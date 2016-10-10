# SYNOPSIS

    dx_snapshot_db.pl [ -engine|d <delphix identifier> | -all ] 
                      < -group group_name | -name db_name | -host host_name | -type dsource|vdb > 
                      [-usebackup yes|no ] 
                      [-backupfileslist backupfile1,backupfile2,...]
                      [-backupfilesfile /path/to/file_with_backup]
                      [ -help|? ] 
                      [ -debug ] 
                      [-parallel p]

# DESCRIPTION

Run the snapshot for all database(s) selected by filter on selected engine(s)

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
- **-dsource name**
Name of dSource

# OPTIONS

- **-usebackup yes|no**
For MS SQL / Sybase dSource only - if this flag is set to yes - snapshot will to loaded from last known backup, if flag is set to no Delphix Engine will run full backup
Default value is no
- **-backupfileslist backupfile1,backupfile2,...**
For Sybase dSource only - specify a list of backup files as a list of comma separated backup file names
- **-backupfilesfile /path/to/file\_with\_backup**
For Sybase dSource only - specify a file contains a list of backup files. One file per line
- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-parallel maxjob**
Run action on all targets in parallel. Limit number of jobs to maxjob.
