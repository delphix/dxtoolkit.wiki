# SYNOPSIS

dx\_ctl\_bundle.pl  \[ -d &lt;delphix identifier> | -all \] 
                  -action download|upload  
                  \[-dirname dirname \] 
                  \[-case number\]
                  \[-debug\]
                  \[ -help|? \]

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

# Arguments

- **-action download|upload**
Action for support bundle
Download to local host or upload into Delphix Cloud 
- **-dirname name**
Directory where downloaded bundle will be saved
- **-case number**
Support case number for upload
- **-help**          
Print this screen
- **-debug**
Turn on debugging
