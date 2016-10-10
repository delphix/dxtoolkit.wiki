# SYNOPSIS

    dx_get_policy.pl [ -engine|d <delphix identifier> | -all ] -policy ( RETENTION | SNAPSYNC | SNAPSHOT  | REFRESH ) | -policyname name [ -group group_name | -name db_name | -host host_name | -type dsource|vdb | -envname environment ] [-export -ourdir dir] [-mapping file] [ -format csv|json ]  [ --help|? ] [ -debug ]

# DESCRIPTION

Get the list of policies from Delphix Engine.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance
- **-policy type**
Choose policy type to display - RETENTION | SNAPSYNC | SNAPSHOT  | REFRESH 

## Filters

Filter databases using one of the following filters

- **-policyname**
Policy Name
- **-group**
Group Name
- **-name**
Database Name
- **-host**
Host Name
- **-type**
Type (dsource|vdb)
- **-envname**
Environment name

# OPTIONS

- **-export**                                                                                                                                            
Export all polices or policy selected by policyname
- **-outdir dir**                                                                                                                                            
Direcotry where policies will be exported
- **-mapping filename**                                                                                                                                            
Export mapping between policies and database / groups into filename.
Use a database filters like name, group, etc to limit mapping export to the particular objects
- **-format**                                                                                                                                            
Display output in csv or json format
If not specified pretty formatting is used.
- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-nohead**
Turn off header output
