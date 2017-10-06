# SYNOPSIS

dx\_get\_sshkey \[ -engine|d &lt;delphix identifier> | -all \] \[ -configfile file \]  
              \[ -help|? \]

# ARGUMENTS

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Run script for all Delphix Engines from config file
- **-configfile file**
Location of the configuration file.
A config file search order is as follow:
- configfile parameter
- DXTOOLKIT\_CONF variable
- dxtools.conf from dxtoolkit location

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging

# EXAMPLES

Display engine public key

    dx_get_sshkey -d Landshark
    ssh-rsa AAAAB3NzaC1yc2EAAAABIddddO/7kftMSY5iYd6y3PstFxoJisRfewfysgqyEgl+FDv6V/OnefwfefewfwefZR1zeIzanMfNk
    Zp7IeB64xvtZ4AGw1FGM2XkY04gIKwQysBhWcL+ddddddddd/ewewewewew/lxRljK46VpGXdFw== root@LandsharkEngine
