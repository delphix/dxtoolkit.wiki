# SYNOPSIS

dx\_logout  \[ -d &lt;delphix identifier> | all \] \[ -help|? \]

# DESCRIPTION

Logout an existing Delphix session from a cookie file

# ARGUMENTS

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging

# EXAMPLES

Logout a Delphix Engine session

    dx_logout -d DE001
    Session logged out from DE001
