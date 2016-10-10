# SYNOPSIS

    dx_ctl_template.pl [ -engine|d <delphix identifier> | -all ] -import | -update  [ -filename filename | -indir dir]  [ -help|? ] [ -debug ] 

# DESCRIPTION

Import or update a VDB template from file name or directory.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

# OPTIONS

- **-import**                                                                                                                                            
Import template from file or directory
- **-update**                                                                                                                                            
Update template from file or directory
- **-filename**
Template filename
- **-indir**                                                                                                                                            
Location of imported templates files
- **-help**          
Print this screen
- **-debug**
Turn on debugging
