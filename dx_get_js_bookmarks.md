# SYNOPSIS

    dx_get_js_bookmarks.pl [-engine|d <delphix identifier> | -all ] [-template_name template_name] [-container_name container_name] [-bookmark_name bookmark_name] 
                           [-realtime] [-container_only] [ -format csv|json ]  [ --help|? ] [ -debug ]

# DESCRIPTION

Get the list of Jet Stream bookmarks from Delphix Engine.

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## Options

- **-template\_name template\_name**
Display bookmarks from template with template\_name (no containers bookmark)
- **-container\_name container\_name**
Display bookmarks from container and template with template\_name and container name
- **-container\_only**
Display container only bookmarks and skip template bookmarks
- **-bookmark\_name bookmark\_name**
Display bookmarks with a bookmark\_name
- **-realtime**
Display exact time of bookmark (works with bookmark name only)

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
