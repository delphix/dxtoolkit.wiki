# SYNOPSIS

    dx_set_envpass.pl [ -engine|d <delphix identifier> | -all ] [ -envname env_name ] -username <username> -password <password> [ --help|? ] [ -debug ]

# DESCRIPTION

Change user password for an environment

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Run script on all engines
- **-envname name** 
Specify an environment name
- **-username user**
Specify a user
- **-password pass**
Specify a password 

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging
