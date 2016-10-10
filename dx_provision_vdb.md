# SYNOPSIS

    dx_provision_vdb.pl [ -engine|d <delphix identifier> | -all ]  
    -group group_name 
    -sourcename src_name 
    -targetname targ_name 
    -dbname db_name | -path vfiles_mountpoint 
    -environment environment_name 
    -type oracle|mssql|sybase|vFiles 
    -envinst OracleHome/MSSQLinstance/SybaseServer
    [-creategroup]
    [-srcgroup Source group]
    [-timestamp LATEST_SNAPSHOT|LATEST_POINT|time_stamp]
    [-template template_name] 
    [-mapfile mapping_file]  
    [-instname SID] 
    [-uniqname db_unique_name] 
    [-mntpoint mount_point ]
    [-noopen]
    [-truncateLogOnCheckpoint]
    [-archivelog yes/no]
    [-postrefresh pathtoscript ]
    [-configureclone pathtoscript ]
    [-prerefresh  pathtoscript ]  
    [-prescript pathtoscript ]
    [-postscript pathtoscript ]
    [-recoveryModel model ]
    [-additionalMount envname,mountpoint,sharedpath]
    [-rac_instance env_node,instance_name,instance_no ]
    [-help] [-debug]

# DESCRIPTION

Provision VDB from a defined source on the defined target environment.

# ARGUMENTS

## Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## VDB arguments

- **-type type**
Type (oracle|mssql|sybase|vFiles)
- **-group name**
Group Name
- **-creategroup**
Specify this option to create a new group on Delphix Engine 
while proviioning a new VDB
- **-sourcename name**
dSource Name
- **-targetname name**
Target name
- **-dbname name**
Target database name
- **-path path**
Mount point location for vFiles
- **-srcgroup Source group**
Group name where source is located
- **-timestamp timestamp**
Time stamp formats: 

    YYYY-MM-DD HH24:MI:SS or LATEST\_POINT for point in time, 

    @YYYY-MM-DDTHH24:MI:SS.ZZZ , YYYY-MM-DD HH24:MI or LATEST\_SNAPSHOT for snapshots.
    @YYYY-MM-DDTHH24:MI:SS.ZZZ is a snapshot name from dx\_get\_snapshot, while YYYY-MM-DD HH24:MI is a 
    snapshot time in GUI format

    Default is LATEST\_SNAPSHOT

- **-location location**
Point in time defined by SCN for Oracle and LSN for MS SQL 
- **-environment environment\_name**
Target environment name
- **-envinst environment\_instance**
Target environment Oracle Home, MS SQL server instance, Sybase server name, etc
- **-template template\_name**
Target VDB template name (for Oracle)
- **-mapfile filename**
Target VDB mapping file (for Oracle)
- **-instname instance\_name**
Target VDB instance name (for Oracle)
- **-uniqname db\_unique\_name**
Target VDB db\_unique\_name (for Oracle)
- **-mntpoint path**
Set a mount point for VDB (for Oracle)
- **-noopen**
Don't open database after provision (for Oracle)
- **-archivelog yes/no**
Create VDB in archivelog (yes - default) or noarchielog (no) (for Oracle)
- **-truncateLogOnCheckpoint**
Truncate a log on checkpoint. Set this parameter to enable truncate operation (for Sybase)
- **-postrefresh pathtoscript **
Post refresh hook
- **-configureclone pathtoscript **
Configure Clone hook
- **-prerefresh  pathtoscript **
Prerefresh hook
- **-prescript  pathtoscript **
Path to prescript on Windows target
- **-postscript  pathtoscript **
Path to postscript on Windows target
- **-recoveryModel model**
Set a recovery model for MS SQL database. Allowed values
BULK\_LOGGED,FULL,SIMPLE
- **-additionalMount envname,mountpoint,sharedpath**
Set an additinal mount point for vFiles - using a syntax
environment\_name,mount\_point,sharedpath

    ex. -additionalMount target1,/u01/app/add,/

- **-rac\_instance env\_node,instance\_name,instance\_no**
Comma separated information about node name, instance name and instance number for a RAC provisioning
Repeat option if you want to provide information for more nodes

    ex. -rac\_instance node1,VBD1,1 -rac\_instance node2,VBD2,2 

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging
