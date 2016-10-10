# SYNOPSIS

    dx_ctl_dsource.pl [ -engine|d <delphix identifier> | -all ]  
     -action create, attach, detach 
     -type dsourcetype
     -sourcename name
     -dsourcename dsourcename
     -group groupname  
     -sourceinst source_instance
     -sourceenv source_environment
     -dbuser username
     -password password
     -source_os_user osusername
     [-logsync yes/no ]
     [-stageinst staging_inst ]
     [-stageenv staging_env ]
     [-stage_os_user staging_osuser ]
     [-backup_dir backup_dir ]
     [-dumppwd password ]
     [-validatedsync mode ]
     [-delphixmanaged yes/no ]
     [-debug ]
     [-version ]
     [-help|? ] 

# DESCRIPTION

Create or attache dSource to a Delphix Engine

# ARGUMENTS

## Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## dSource arguments

- **-type**
Type (oracle|sybase)
- **-action**
Action - create, attach, detach 
- **-group**
Source Group Name
- **-sourcename**
Database Name
- **-dsourcename**
dSource name
- **-sourceinst source\_instance**
Source database instance / home
- **-sourceenv source\_environment**
Source database environment name
- **-dbuser username**
Database user
- **-password password**
Database password
- **-source\_os\_user osusername**
Source database os user
- **-stageinst staging\_inst**
Staging database instance
- **-stageenv staging\_env**
Staging database environment
- **-stage\_os\_user staging\_osuser**
Staging database os user
- **-backup\_dir backup\_dir**
Backup location
- **-logsync yes/no**
Enable or no LogSync for dSource. Default LogSync is disabled.
- **-dumppwd password**
Password for backup used to create dsource
- **-validatedsync mode**
Set validated sync mode for MS SQL. Allowed values 
TRANSACTION\_LOG, FULL, FULL\_OR\_DIFFERENTIAL
- **-delphixmanaged yes/no**
Use Delphix Manage backup mode for MS SQL

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging
