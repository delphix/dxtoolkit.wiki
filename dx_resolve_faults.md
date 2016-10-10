# SYNOPSIS

    dx_resolve_faults.pl [ -engine|d <delphix identifier> | -all ] [-fault FAULTREF | all] [-st timestamp] [-et timestamp] [-severity severity] [-status status] [-target target]
                     [ -format csv|json ]  [ --help|? ] [ -debug ]

# DESCRIPTION

Resolve faults of Delphix Engine defined by filters

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Resolve faults on all Delphix appliance

## Filters

- **-fault faultref | all**
Resolve fault defined by fault ref or all faults limited by filter

Filter faults using one of the following filters if fault parameter is set to all

- **-severity**
Fault severity - WARNING / CRITICAL
- **-status**
Fault status - ACTIVE / RESOLVED
- **-target**
Fault target ( VDB name, target host name)

# OPTIONS

- **-st timestamp**
Start time for faults list - default value is 7 days
- **-et timestamp**
End time for faults list 
- **-format**                                                                                                                                            
Display output in csv or json format
If not specified pretty formatting is used.
- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-nohead**
Turn off header output
