# SYNOPSIS

    dx_ctl_users.pl [ -engine|d <delphix identifier> | -all ] [-file filename] [-profile filename] [ --help|? ] [ -debug ]

# DESCRIPTION

Control an users in Delphix Engine using a CSV file

# ARGUMENTS

## Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## Options

- **-file filename **
CSV file name with user definition and actions
Field list
command, username, firstname, lastname, email, workphone, homephone, mobilephone, authtype, principal, password, is\_admin
- **-profile filename **
CSV file name with user profile definition. It can be generated using dx\_get\_users profile option. 
Field list
username, target\_type, target\_name, role

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging
