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
