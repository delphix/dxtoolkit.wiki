# SYNOPSIS

    dx_get_users.pl [ -engine|d <delphix identifier> | -all ] [ -format output_format ] [-save file_name] [-user <username> | all] [-profile filename] 
                    [ -export filename ] [ --help|? ] [ -debug ]

# DESCRIPTION

Get users information from Delphix Engine.

# ARGUMENTS

## Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## Options

- **-format csv|json **
Define output format - csv or json
Pretty print if not specified
- **-save file\_name**
Save data into file instead of screen
- **-username use\_name | all**
Specify a username to display user profile for
- **-export filename**
Export users into file compatible with dx\_ctl\_users script
- **-profile filename**
Export users profile into file compatible with dx\_ctl\_users script

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging
- **-nohead**
Turn off csv and pretty print headers
