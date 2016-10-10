# SYNOPSIS

    dx_ctl_env.pl [ -engine|d <delphix identifier> | -all ] [ -name env_name | -reference reference ]  -acton <enable|disable|refresh> [ --help|? ] [ -debug ]

# DESCRIPTION

Control environments

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## Actions

- **-action** enable|disable|refresh
Run an action specified for environments selected by filter or all environments deployed on Delphix Engine

## Filters

- **-name**
Environment Name
- **-reference**
Database Name

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging
