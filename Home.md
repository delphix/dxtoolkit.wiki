## Overview
DxToolkit is a set of scripts, which are delivered by Delphix professional services team. DxToolkit scripts look and feel like UNIX executables, following the typical conventions of using flags for arguments. DxToolkit is written in Perl, but no knowledge of Perl is required unless you want to extend it. In fact, no programming experience whatsoever is required to use the DxToolkit.

## Working with DxToolkit
### Configuration
DxToolkit reads the configuration file in JSON format.
By default it's looking for _dxtools.conf_ file in location of dxtoolkit script.
Configuration file location can specified by _-configfile_ parameter or value of environment
variable DXTOOLKIT_CONF.

Field description

* _hostname_ Delphix identifier
* _ip__address_ Delphi appliance IP address or hostname
* _username_ Delphix username
* _password_ Delphix username password [ if password is blank or not specified script will ask for it and create a session ]
* _port_ Delphix port no
* _default_ true|false <default delphix identified reference for toolkit>
* _encrypted_ true|false <true – encrypted password in dxtools.conf>
* _protocol_ http|https 

Example

    {
    	"data":[
    	{
    		"hostname" : "Landshark",
    		"ip_address" : "delphix01",
    		"username" : "delphix_admin",
    		"password" : "delphix",
    		"port" : "80",
    		"default" : "false",
    		"encrypted" : "false",
    		"timeout" : "60"
    	},
    	{
    		"hostname" : "Landshark2",
    		"ip_address" : "delphix02",
    		"username" : "delphix_admin",
    		"password" : "delphix",
    		"port" : "443",
    		"default" : "true",
                "protocol" : "https",
    		"encrypted" : "false"
    	},
    	{
    		"hostname" : "Delphix32",
    		"ip_address" : "192.168.1.32",
    		"username" : "delphix_admin",
    		"password" : "#papapaewiru32472931u12",
    		"port" : "80",
    		"default" : "true",
    		"encrypted" : "true"
    	}
    	]
    }

### Connecting to Delphix engines

DxToolkit can run an operation on one or all engines configured in configuration file. After successful
connection to the Delphix Engine a session is saved for a future usage. Default expired time for a session is set to 30 min and it's a Delphix Engine not a DxToolkit parameter. An existing user session can be destroyed using dx_logout command. 

* _-d name_ or _–engine name_ Run command for one Delphix Engine specified by _name_
* _-all_ Run command for all Delphix Engines defined in configuration file
* _-dever_ Set version of API to particular Delphix Engine version. Supported values are 4.1, 4.2, 4.3, 5.0

### Common parameters

* _-configfile file_ Location of configuration file
* _-version_ Display version
* _-debug n_ Enable debug mode at level n
* _-help_ Display help
* _-format_ Format ( [pretty] | csv | json )
* _-nohead_ Turns off header


## DxToolkit commands

List of DxToolkit command can be found [here](https://github.com/delphix/dxtoolkit/wiki/dxtoolkit_list)
## Examples

* [Delphix replication – copy additional metadata from the source to the target engine](https://github.com/delphix/dxtoolkit/wiki/delphix_replication)
* [Delphix metadata backup](https://github.com/delphix/dxtoolkit/wiki/Backup-Delphix-Engine-metadata)
