# SYNOPSIS

dx\_get\_appliance \[-d &lt;delphix identifier> | -all \] 
                 \[-format csv|json \] 
                 \[-nohead \] 
                 \[-details \]
                 \[-help|? \]

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance
- **-configfile file**
Location of the configuration file.
A config file search order is as follow:
- configfile parameter
- DXTOOLKIT\_CONF variable
- dxtools.conf from dxtoolkit location

# OPTIONS

- **-details**
Display vCPU and vMemory
- **-format**
Display output in csv or json format
If not specified pretty formatting is used.
- **-nohead**
Turn off header 
- **-help**          
Print this screen
- **-debug**
Turn on debugging

# EXAMPLES

Display a Delphix Engine summary

    dx_get_appliance -d Landshark5

    Appliance            Status   Version  Total (GB) Used (GB)  Free (GB)  PctUsed(%) dSource# VDBs#    Total Ob
    -------------------- -------- -------- ---------- ---------- ---------- ---------- -------- -------- --------
    Landshark5           UP       5.0.5.1  28.82      5.20       23.62      0.18       8        4        12
