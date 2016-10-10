# SYNOPSIS

    dx_set_key.pl [ -engine|d <delphix identifier> | -all ]  -group group_name | -name db_name | -host host_name   <-key password>

    [-help] [-debug]

# DESCRIPTION

Set an encryption password for MS SQL and Sybase dSource specified by filter parameter

# ARGUMENTS

## Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance
- **-key password**
Specify an encryption password 

## Filters

Filter databases using one of the following filters

- **-group**
Group Name
- **-name**
Database Name
- **-host**
Host Name

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging
