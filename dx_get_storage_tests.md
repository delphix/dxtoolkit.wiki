# SYNOPSIS

    dx_get_storage_tests.pl [-engine|d <delphix identifier> | -all ] 
                            [-iorc path]
                            [-testid ref] 
                            [-details] 
                            [-gradeonly yes/no]
                            [-format csv|json]  
                            [-help|? ] [ -debug ]

# DESCRIPTION

Get the results of the network tests

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

# OPTIONS

- **-testid ref**
Limit displayed tests to ref
- **-iorc path**
Extract IORC card into path 
- **-details**
Display details for storage test
- **-gradeonly yes/no**
Display results with grades (default) or all results
- **-format**
Display output in csv or json format
If not specified pretty formatting is used.
- **-help**
Print this screen
- **-debug**
Turn on debugging
