# SYNOPSIS

    dx_provision_vdb [ -engine|d <delphix identifier> | -all ] [ -configfile file ]
                     -group group_name
                     -sourcename src_name
                     -targetname targ_name
                     -dbname db_name | -path vfiles_mountpoint
                     -environment environment_name
                     -type oracle|mssql|sybase|vFiles|postgresql
                     -envinst OracleHome/MSSQLinstance/SybaseServer|Postgresql
                     [-creategroup]
                     [-srcgroup Source group]
                     [-timestamp LATEST_SNAPSHOT|LATEST_POINT|time_stamp]
                     [-template template_name]
                     [-mapfile mapping_file]
                     [-instname SID]
                     [-uniqname db_unique_name]
                     [-mntpoint mount_point ]
                     [-cdb container_name]
                     [-cdbuser username]
                     [-cdbpass password]
                     [-noopen]
                     [-newdbid]
                     [-truncateLogOnCheckpoint]
                     [-archivelog yes/no]
                     [-configureclone [hookname,]template|filename[,OS_shell] ]
                     [-prerefresh  [hookname,]template|filename[,OS_shell] ]
                     [-postrefresh [hookname,]template|filename[,OS_shell] ]
                     [-prerewind [hookname,]template|filename[,OS_shell] ]
                     [-postrewind [hookname,]template|filename[,OS_shell] ]
                     [-presnapshot [hookname,]template|filename[,OS_shell] ]
                     [-postsnapshot [hookname,]template|filename[,OS_shell] ]
                     [-prestart [hookname,]template|filename[,OS_shell] ]
                     [-poststart [hookname,]template|filename[,OS_shell] ]
                     [-prestop [hookname,]template|filename[,OS_shell] ]
                     [-poststop [hookname,]template|filename[,OS_shell] ]
                     [-prescript pathtoscript ]
                     [-postscript pathtoscript ]
                     [-recoveryModel model ]
                     [-snapshotpolicy name]
                     [-retentionpolicy name]
                     [-additionalMount envname,mountpoint,sharedpath]
                     [-rac_instance env_node,instance_name,instance_no ]
                     [-redoGroup N]
                     [-redoSize N]
                     [-listeners listener_name]
                     [-hooks path_to_hooks]
                     [-envUser username]
                     [-maskingjob jobname]
                     [-maskedbyscript]
                     [-autostart yes]
                     [-vcdbname name]
                     [-vcdbgroup groupname]
                     [-vcdbdbname vcdb_name]
                     [-vcdbuniqname vcdb_unique_name]
                     [-vcdbinstname vcdb_instance_name]
                     [-vcdbtemplate vcdb_template_name]
                     [-vcdbrac_instance env_node,instance_name,instance_no]
                     [-vdbtdepassword vcdb_TDE_keystore_password]
                     [-vcdbtdekeystore vcdb_TDE_keystore_location]
                     [-customerenvfile path_to_env_file[,nodename]]
                     [-customerenvpair key,value[,nodename]]
                     [-tdeparentpassword tde_parent_keystore_password
                      -tdeparentpath tde_parent_keystore_path
                      -tdeexportsecret tde_export_secret]
                     [-tdekeyid tde_key_id]
                     [-tdecdbpassword tde_cdb_keystore_password]
                     [-customparameters (param_name=value)|(#param_name)]
                     [-datapatch no|yes]
                     [-help] [-debug]

# DESCRIPTION

Provision VDB from a defined source on the defined target environment.
dx\_provision\_vdb.pl -d dxtest -type postgresql -group "Untitled" -creategroup -sourcename "pioro"  -srcgroup "Untitled" -targetname "postvdb"  -dbname "postvdb" -environment "marcinposttgt.dlpxdc.co"  -envinst "Postgres vFiles (15.2)"  -envUser "postgres"  -hooks /tmp/postvdb.dbhooks  -mntpoint "/mnt/provision/postvdb" -port "5444" -customparameters "deadlock\_timeout=123s" -customparameters "#max\_connections"
&#x3d;head1 ARGUMENTS

## Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance
- **-configfile file**
Location of the configuration file.
A config file search order is as follow:
- configfile parameter
- DXTOOLKIT\_CONF variable
- dxtools.conf from dxtoolkit location

## VDB arguments

- **-type type**
Type (oracle|mssql|sybase|db2|vFiles)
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
Set a mount point for VDB (for Oracle and Sybase)
- **-cdb container\_name**
Set a target container database for vPDB
- **-cdbuser username**
User to discover CDB container in Delphix - it should be c## user
- **-cdbpass pass**
Password for cdbuser to discover CDB container
- **-vcdbname name**
Set a virtual CDB name for vPDB
- **-vcdbdbname name**
Set a virtual CDB database name for vPDB
- **-vcdbuniqname vcdb\_unique\_name**
Set a virtual CDB unique database name for vPDB
If not set, it will be equal to vcdbdbname
- **-vcdbinstname vcdb\_instance\_name**
Set a virtual CDB instance name for vPDB
If not set, it will be equal to vcdbdbname
- **-vcdbgroup groupname**
Set a virtual CDB groupname
- **-vcdbtemplate vcdb\_template\_name**
Set a virtual CDB template
- **-vcdbrac\_instance env\_node,instance\_name,instance\_no**
Comma separated information about node name, instance name and instance number for a RAC vCDB provisioning
Repeat option if you want to provide information for more nodes

    ex. -vcdbrac\_instance node1,vCBD1,1 -vcdbrac\_instance node2,vCBD2,2

- **-vdbtdepassword vcdb\_TDE\_keystore\_password**
VCDB password for a new keystore
- **-vcdbtdekeystore vcdb\_TDE\_keystore\_location**
VCDB location of the new keystore
- **-noopen**
Don't open database after provision (for Oracle)
- **-newdbid**
Generate a new DBID for a VDB (for Oracle)
- **-archivelog yes/no**
Create VDB in archivelog (yes - default) or noarchielog (no) (for Oracle)
- **-truncateLogOnCheckpoint**
Truncate a log on checkpoint. Set this parameter to enable truncate operation (for Sybase)
- **-prescript  pathtoscript**
Path to prescript on Windows target
- **-postscript  pathtoscript**
Path to postscript on Windows target
- **-snapshotpolicy policy\_name**
Snapshot policy name for VDB
- **-maskingjob jobname**
Name of masking job to use during VDB provisioning
- **-maskedbyscript**
Database will be created as masked VDB but user is responsible
to provide hooks with script to run custom masking
- **-retentionpolicy retention\_policy**
Retention policy name for VDB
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

- **-redoGroup N**
Create N redo groups
- **-redoSize N**
Each group will be N MB in size
- **-listeners listener\_name**
Use listener named listener\_name
- **-hooks path\_to\_hooks**
Import hooks exported using dx\_get\_hooks
- **-envUser username**
Use an environment user "username" for provisioning database
- **-autostart yes**
Set VDB autostart flag to yes. Default is no
- **-customerenvfile path\_to\_env\_file\[,nodename\]**
Set a customer environment file. Path\_to\_env\_file is a path on the target server.
In the cluster environment, nodename is a name of node there this environment file is placed.
If there is no nodename in cluster environment, it will be implemented to all nodes.
- **-customerenvpair key,value\[,nodename\]**
Set a customer environment key:value pair.
In the cluster environment, nodename is a name of node there this environment file is placed.
If there is no nodename in cluster environment, it will be implemented to all nodes.
- **-tdeparentpassword tde\_parent\_keystore\_password**
Password for parent keystore for Oracle TDE MT support
- **-tdeparentpath tde\_parent\_keystore\_path**
Path to parent keystore for Oracle TDE MT support
- **-tdeexportsecret tde\_export\_secret**
Secret to protect exported keys for Oracle TDE MT support
- **-tdekeyid tde\_key\_id**
Key id to use for Oracle TDE MT support (this is an optional parameter)
- **-tdecdbpassword tde\_cdb\_keystore\_password**
Password for an existing target CDB keystore (this is an optional parameter is password of the CDB is already set)
- **-customparameters (param\_name=value)|(#param\_name)**
Provide a custom parameter for Postgresql. For more then one parameter, use -customparameters multiple times.
To comment an existing variable inside Postgresql VDB, put a # sign before a parameter.
- **-datapatch no|yes**
Invoke datapatch for Oracle database. Default value is no

## Hooks

Hook definition.

File name is a path to a file with a hook body on machine
with dxtoolkit.

Template name is an operational template name

Allowed combinations:

    - hookname,template_name,OS_shell

    - hookname,filename,OS_shell

    - hookname,template_name

    - hookname,filename

    - template_name

    - filename

OS sheel allowed:
\- BASH - to force bash
\- SHELL - to use default OS user shell
\- PS - to force PowerShell 2
\- PSD - to use default PowerShell

- **-configureclone \[hookname,\]template|filename\[,OS\_shell\]**
Configure Clone hook
- **-prerefresh \[hookname,\]template|filename\[,OS\_shell\]**
Pre refresh hook
- **-postrefresh \[hookname,\]template|filename\[,OS\_shell\]**
Post refresh hook
- **-prerewind \[hookname,\]template|filename\[,OS\_shell\]**
Pre rewind hook
- **-postrewind \[hookname,\]template|filename\[,OS\_shell\]**
Post rewind hook
- **-presnapshot \[hookname,\]template|filename\[,OS\_shell\]**
Pre snapshot hook
- **-postsnapshot \[hookname,\]template|filename\[,OS\_shell\]**
Post snapshot hook
- **-prestart \[hookname,\]template|filename\[,OS\_shell\]**
Pre start hook
- **-poststart \[hookname,\]template|filename\[,OS\_shell\]**
Post start hook
- **-prestop \[hookname,\]template|filename\[,OS\_shell\]**
Pre stop hook
- **-poststop \[hookname,\]template|filename\[,OS\_shell\]**
Post stop hook

# OPTIONS

- **-help**
Print usage information
- **-debug**
Turn on debugging

# EXAMPLES

Provision an Oracle VDB using latest snapshot

    dx_provision_vdb -d Landshark -sourcename "Employee Oracle DB" -dbname autoprov -targetname autoprov -group Analytics -environment LINUXTARGET -type oracle -envinst "/u01/app/oracle/product/11.2.0/dbhome_1"
    Starting provisioning job - JOB-232
    0 - 7 - 11 - 13 - 18 - 40 - 48 - 52 - 56 - 58 - 59 - 60 - 62 - 63 - 75 - 100
    Job JOB-232 finised with state: COMPLETED VDB created.

Provision an Oracle vPDB using a virtual vCDB

    dx_provision_vdb -d Landshark -type oracle -group "test" -creategroup -sourcename "PDBX1"  -srcgroup "Sources" -targetname "vPDBtest"  -dbname "vPDBtest" -environment "marcintgt"  -envinst "/u01/app/ora12102/product/12.1.0/dbhome_1"  -envUser "ora12102"  \
    -vcdbtemplate slon -vcdbname ala -vcdbdbname slon -vcdbgroup test -mntpoint "/mnt/provision"
    Starting provisioning job - JOB-203
    0 - 11 - 15 - 75 - 100
    Job JOB-203 finished with state: COMPLETED
    VDB created..

Provision an Oracle vPDB with TDE

Provision a Sybase VDB using a latest snapshot

    dx_provision_vdb -d Landshark -group Analytics -sourcename 'ASE pubs3 DB' -targetname testsybase -dbname testsybase -environment LINUXTARGET -type sybase -envinst LINUXTARGET
    Starting provisioning job - JOB-158139
    0 - 11 - 15 - 75 - 100
    Job JOB-158139 finised with state: COMPLETED

Provision a Sybase VDB using a snapshot name "@2015-09-08T08:46:47.000" (to list snapshots use dx\_get\_snapshots)

    dx_provision_vdb -d Landshark -group Analytics -sourcename 'ASE pubs3 DB' -targetname testsybase -dbname testsybase -environment LINUXTARGET -type sybase -envinst LINUXTARGET -timestamp "@2015-09-08T08:46:47.000"
    Starting provisioning job - JOB-158153
    0 - 11 - 15 - 63 - 100
    Job JOB-158153 finised with state: COMPLETED VDB created.

Provision a vFiles using a latest snapshot

    dx_provision_vdb -d Landshark43 -group Analytics -sourcename "files" -targetname autofs -path /mnt/provision/home/delphix -environment LINUXTARGET -type vFiles
    Starting provisioning job - JOB-798
    0 - 7 - 11 - 75 - 100
    Job JOB-798 finised with state: COMPLETED VDB created.

Provision a empty vFiles

    dx_provision_vdb -d Landshark5 -type vFiles -group "Test" -creategroup -empty -targetname "vFiles" -dbname "/home/delphix/de_mount" -environment "LINUXTARGET" -envinst "Unstructured Files"  -envUser "delphix"
    Starting provisioning job - JOB-900
    0 - 7 - 11 - 75 - 100
    Job JOB-900 finised with state: COMPLETED VDB created.

Provision a DB2 VDB using a latest snapshot
 dx\_provision\_vdb -group "test" -sourcename employees -targetname v\_employees -dbname v\_employees -environment "db2-target-host" -type db2 -envinst "db2inst1 - 10.5.0.8 - db2ese"

Provision a MS SQL using a latest snapshot

    dx_provision_vdb -d Landshark -group Analytics -sourcename AdventureWorksLT2008R2 -targetname autotest - dbname autotest -environment WINDOWSTARGET -type mssql -envinst MSSQLSERVER
    Starting provisioning job - JOB-158159
    0 - 3 - 11 - 18 - 75 - 100
    Job JOB-158159 finised with state: COMPLETED VDB created.

Provision a MS SQL using a snapshot from "2015-09-23 10:23"

    dx_provision_vdb -d Landshark -group Analytics -sourcename AdventureWorksLT2008R2 -targetname autotest - dbname autotest -environment WINDOWSTARGET -type mssql -envinst MSSQLSERVER -timestamp "2015-09-23 10:23"
    Starting provisioning job - JOB-158167
    0 - 3 - 11 - 18 - 67 - 75 - 100
    Job JOB-158167 finised with state: COMPLETED VDB created.

Provision a Postgresql VDB 

    dx_provision_vdb -d dxtest -type postgresql -group "Untitled" -sourcename "pioro" -targetname "postvdb"  -dbname "postvdb" -environment "POSTTGT"  -envinst "Postgres vFiles (15.2)"  -mntpoint "/mnt/provision/postvdb" -port "5444" -customparameters "deadlock_timeout=123s" -customparameters "#max_connections"
    Starting job - JOB-608
    0 - 7 - 11 - 18 - 75 - 100
    Job JOB-608 finished with state: COMPLETED
    VDB created.
