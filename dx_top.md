# SYNOPSIS

dx\_top -d &lt;delphix identifier> \[ -st "DD-MON-YYYY \[HH24:MI:SS\]" -et "DD-MON-YYYY \[HH24:MI:SS\]" \] \[-loop no\] \[-i 1,60,3600\]

# DESCRIPTION

Get the information about engine in line format.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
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
