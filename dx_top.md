# SYNOPSIS

dx\_top \[ -engine|d &lt;delphix identifier> \] \[ -configfile file \] 
       \[ -st "YYYY-MM-DD \[HH24:MI:SS\]" -et "YYYY-MM-DD \[HH24:MI:SS\]" \] 
       \[-loop no\] 
       \[-i 1,60,3600\]

# DESCRIPTION

Get the information about engine in line format.

# ARGUMENTS

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-configfile file**
Location of the configuration file.
A config file search order is as follow:
- configfile parameter
- DXTOOLKIT\_CONF variable
- dxtools.conf from dxtoolkit location
- **-stat t|l**
Statictics t - throughput (default), l - latency
- **-st**
Start time 
- **-et**
End time 
- **-loop no**
Number of loops for real time monitoring. There is a 5 seconds delay between checks
- **-i 1,60,3600**
Sampling resolution in seconds
- **-help**          
Print this screen
- **-debug**
Turn on debugging
