# SYNOPSIS

    dx_get_bookmarks.pl [ -engine|d <delphix identifier> | -all ] [-name bookmark_name] [-dbname database_name] 
                     [ -format csv|json ]  [ --help|? ] [ -debug ]

# DESCRIPTION

Get the list of bookmarks from Delphix Engine.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## Filters

Filter bookmarks using one of the following filters

- **-name bookmark\_name**
Bookmark name to create or delete
- **-dbname database\_name**
Name of database to create bookmark for

# OPTIONS

- **-format**                                                                                                                                            
Display output in csv or json format
If not specified pretty formatting is used.
- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-nohead**
Turn off header output
