# SYNOPSIS

    dx_ctl_policy.pl [ -engine|d <delphix identifier> | -all ] -import | -update | -mapping mapping_file [ -filename filename | -indir dir]  [ -help|? ] [ -debug ] 

# DESCRIPTION

Import or update a Delphix Engine policy from file name or directory.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance
- **-import**                                                                                                                                            
Import policy from file or directory
- **-update**                                                                                                                                            
Update policy from file or directory
- **-mapping mapping\_file**                                                                                                                                            
Apply policy to databases / groups using mapping file mapping\_file

# OPTIONS

- **-filename**
Template filename
- **-indir**                                                                                                                                            
Location of imported templates files
- **-help**          
Print this screen
- **-debug**
Turn on debugging
