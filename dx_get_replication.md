# SYNOPSIS

    dx_get_replication.pl [ -engine|d <delphix identifier> | -all ] [-cron] [ -format csv|json ]  [ -help|? ] [ -debug ]

# DESCRIPTION

Get the information about engine replication.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

# OPTIONS

- **-list**
Display list of replication profiles
- **-last**
Display last status of replication profile
- **-cron**
Display schedule using a cron expression
- **-format**                                                                                                                                            
Display output in csv or json format
If not specified pretty formatting is used.
- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-details**
Display more information about database capacity
- **-nohead**
Turn off header output

# EXAMPLES

Last replication status

    dx_get_replication.pl -d Landshark5 -last
    Appliance  Profile name         Replication target   Last replication          Avg throu Transfered
    ---------- -------------------- -------------------- ------------------------- --------- ----------
    de         DBE_Replica          de-rep                2016-10-13 08:30:01 PDT       26.76    196.99
