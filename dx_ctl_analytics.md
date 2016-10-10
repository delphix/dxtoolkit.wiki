# SYNOPSIS

    dx_ctl_analytics.pl ( -d <delphix identifier> | -all ) 
                          -type <cpu|disk|nfs|iscsi|network|nfs-by-client|nfs-all|all|standard|comma separated names> 
                          -action start|stop|restart|display|create|delete
                          [-format csv|json]
                          [-debug]

# DESCRIPTION

Control analytics collector inside Delphix Engine

# ARGUMENTS

- **-t**
Type: cpu|disk|nfs|iscsi|network|nfs-by-client|nfs-all|all|standard|comma separated names

    ex.
    \-t all - for all analytics

    \-t standard - for cpu,disk,network and nfs analytics

    \-t cpu,disk - for cpu and disk

- **-action start|stop|restart|display|create|delete**
Choose action on selected analytic type

    Custom analytics can be created or deleted using create or delete operation and following types: nfs-by-client, nfs-all

# OPTIONS

- **-format**                                                                                                                                            
Display output in csv or json format
If not specified csv formatting is used.
- **-nohead**
Turn off header output
- **-help**          
Print this screen
- **-debug**          
Turn on debugging
