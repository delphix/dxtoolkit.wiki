# SYNOPSIS

    dx_ctl_env [ -engine|d <delphix identifier> | -all ] [ -configfile file ]
               [ -name env_name | -reference reference ]  
               -acton <enable|disable|refresh|adduser|addrepo|adddatabase|addlistener|deleteuser|deleterepo|deletedatabase|deletelistener>
               [-dbname dbname]
               [-instancename instancename]
               [-uniquename db_unique_name]
               [-jdbc jdbc_connection_string]
               [-listenername listenername]
               [-endpoint ip:port] 
               [-username name]
               [-authtype password|systemkey]
               [-password password]
               [-repotype oracle|vfiles]
               [-repopath ORACLE_HOME]
               [-help|? ] 
               [-debug ]

# DESCRIPTION

Control environments

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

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

## Actions

- **-action** &lt;enable|disable|refresh|adduser|addrepo|adddatabase|addlistener|deleteuser|deleterepo|deletedatabase|deletelistener>
Run an action specified for environments selected by filter or all environments deployed on Delphix Engine

## Filters

- **-name**
Environment Name

# OPTIONS

- **-dbname dbname**
Name of database to add (use with adddatabase)
- **-instancename instancename**
Name of database instance to add (use with adddatabase)
- **-uniquename db\_unique\_name**
Unique name of database to add (use with adddatabase)
- **-jdbc IP:PORT:SID | IP:PORT/SERVICE**
JDBC connection string (use with adddatabase)
- **-listenername listenername**
Listener name (use with addlistener)
- **-endpoint ip:port**
Listener endpoint (use with addlistener)
- **-username username**
Username to add (use with adduser)
- **-authtype password|systemkey**
Authentication type for user (use with adduser)
- **-password password**
Password for user (use with adduser)
- **-repotype oracle|vfiles**
Repository type to add (only Oracle and vFiles support for now - use with addrepo or adddatabase)
- **-repopath ORACLE\_HOME**
Oracle Home to add (use with addrepo)
- **-bits 32|64**
Oracle Home binary bit version (32/64) 
- **-ohversion x.x.x.x**
Oracle Home version ex. 11.2.0.4 or 12.1.0.2
- **-oraclebase path**
Oracle Base path
- **-help**          
Print this screen
- **-debug**
Turn on debugging

# EXAMPLES

Disabling environmanet 

    dx_ctl_env -d Landshark -name LINUXTARGET -action disable Disabling environment LINUXTARGET
    Disabling environment LINUXTARGET

Enabling environment

    dx_ctl_env -d Landshark -name LINUXTARGET -action enable 
    Enabling environment LINUXTARGET
    Starting job JOB-234 for environment LINUXTARGET.
    0 - 100
    Job JOB-234 finised with state: COMPLETED

Refreshing environment

    dx_ctl_env -d Landshark -name LINUXTARGET -action refresh
    Refreshing environment LINUXTARGET
    Starting job JOB-7544 for environment LINUXTARGET.
    0 - 40 - 100
    Job JOB-7544 finished with state: COMPLETED
    

Adding an Oracle Home not discovered automatically 

    dx_ctl_env -d Landshark51 -name LINUXTARGET -action addrepo -repotype oracle -repopath /u01/app/oracle/121_64 -bits 64 -ohversion 12.1.0.2 -oraclebase /u01/app/oracle
    Adding repository /u01/app/oracle/121_64 to environment LINUXTARGET
    Repository /u01/app/oracle/121_64 created
    

Deleteing an Oracle Home 

    dx_ctl_env -d Landshark51 -name LINUXTARGET -action deleterepo  -repopath /u01/app/oracle/121_64
    Deleting repository /u01/app/oracle/121_64 from environment LINUXTARGET
    Repository /u01/app/oracle/121_64 deleted
    

Adding an additional user to environment

    dx_ctl_env -d Landshark51 -name LINUXTARGET -action adduser -username www-data -authtype password -password delphix
    Adding user to environment LINUXTARGET
    User www-data created
    

Deleting an additional user from environment 

    dx_ctl_env -d Landshark51 -name LINUXTARGET -action deleteuser -username www-data
    Deleting user from environment LINUXTARGET
    User www-data deleted
    

Adding an additional listener called ADDLIS

    dx_ctl_env -d Landshark51 -name LINUXTARGET -action addlistener -listenername ADDLIS -endpoint 127.0.0.1:1522
    Adding listener to environment LINUXTARGET
    Listener ADDLIS created 
    

Deleting an additional listener called ADDLIS

    dx_ctl_env -d Landshark51 -name LINUXTARGET -action deletelistener -listenername ADDLIS
    Adding listener to environment LINUXTARGET
    Listener ADDLIS deleted
    

Adding an Oracle database rmantest into environment

    dx_ctl_env -d Landshark51 -name LINUXTARGET -action adddatabase -dbname rmantest -instancename rmantest -uniquename rmantest -jdbc 172.16.111.222:1521:rmantest -repopath "/u01/app/oracle/12.1.0.2/rachome1"
    Adding database rmantest into /u01/app/oracle/12.1.0.2/rachome1 on environment LINUXTARGET
    Database rmantest added into /u01/app/oracle/12.1.0.2/rachome1 

Deleting an Oracle database rmantest from environment

    dx_ctl_env -d Landshark51 -name LINUXTARGET -action deletedatabase -dbname rmantest -repopath "/u01/app/oracle/12.1.0.2/rachome1"
    Deleting database rmantest from /u01/app/oracle/12.1.0.2/rachome1 on environment LINUXTARGET
    Database rmantest deleted from /u01/app/oracle/12.1.0.2/rachome1
    

Adding a vfiles into environment 

    dx_ctl_env -d Landshark51 -name LINUXSOURCE -action adddatabase -dbname swingbench -repotype vfiles -vfilepath "/home/delphix/swingbench"
    Adding vfiles /home/delphix/swingbench as swingbench into environment LINUXSOURCE
    vFiles source /home/delphix/swingbench added into environment LINUXSOURCE

Delete a vfiles from environment

    dx_ctl_env -d Landshark51 -name LINUXSOURCE -action deletedatabase -dbname swingbench -repotype vfiles
    Deleting vfiles swingbench from environment LINUXSOURCE
    Database swingbench deleted from Unstructured Files
