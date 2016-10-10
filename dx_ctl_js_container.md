# SYNOPSIS

dx\_ctl\_js\_container    \[ -engine|d &lt;delphix identifier> | -all \] -action reset|refresh|recover -container\_name container\_name 
                       \[-template\_name template\_name\]  
                       \[-timestamp timestamp\]
                       \[ -help|? \] \[ -debug \]

# DESCRIPTION

Run a action on the JetStream container

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance
- **-action reset|refresh|recover**
Run a action on the container

    \- reset - reset JS container to latest point
    \- refresh - refresh JS container from latest point of template
    \- recover - recover a JS container to point in time or bookmark

- **-container\_name container\_name**
Name of container to run action on 
- **-template\_name template\_name**
Name of container's templates

# OPTIONS

- **-timestamp "YYYY-MM-DD HH24:MI:SS" or bookmark name **                                                                                                                                            
Use timestamp or bookmark name to recover container
- **-help**          
Print this screen
- **-debug**
Turn on debugging
