# SYNOPSIS

dx\_get\_cpu -d &lt;delphix identifier> 
           \[ -w &lt;warning % used>  \] 
           \[ -c &lt;critical % used> \]
           \[ -raw \] 
           \[ -st "DD-MON-YYYY \[HH24:MI:SS\]" \] 
           \[ -et "DD-MON-YYYY \[HH24:MI:SS\]" \] 
           \[ -debug \] 
           \[ -help|-? \]

# ARGUMENTS

    -help,-?          Print this screen
    -d                 Delphix Server (from dxtools.conf)

# OPTIONS

    -w                 Warning level % Used (Integer, Default 75)
    -c                 Critical level % Used (Integer, Default 95)
    -st                Start Time in format "DD-MON-YYYY [HH24:MI:SS]" (Optional)
    -et                End Time in format "DD-MON-YYYY [HH24:MI:SS]" (Optional, default "now")
    -raw               Show Raw Data, instead of average
    -debug             Show Debug info
