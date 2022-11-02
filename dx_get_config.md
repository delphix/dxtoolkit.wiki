# SYNOPSIS

    dx_get_config [-engine|d <delphix identifier> | -all ]
                  [-format csv|json]
                  [-help|? ]
                  [-debug ]

# DESCRIPTION

Display Delphix Engine configuration

# ARGUMENTS

Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.
Warning - this scripts require a sysadmin user to run

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance
- **-configfile file**
Location of the configuration file.
A config file search order is as follow:
- configfile parameter
- DXTOOLKIT\_CONF variable
- dxtools.conf from dxtoolkit location

# OPTIONS

- **-format**
Display output in csv or json format
If not specified pretty formatting is used.
- **-help**
Print this screen
- **-debug**
Turn on debugging

# EXAMPLES

Display a Delphix Engine configuration

    dx_get_config -d Landshark5sys

    engine name                         parameter name                 value
    ----------------------------------- ------------------------------ ------------------------------
    dxtestsys                           dns_dns_domain                 delphix.com
    dxtestsys                           dns_dns_server                 172.16.105.2,172.16.101.11
    dxtestsys                           ldap_status                    Disabled
    dxtestsys                           snmp_snmp_servers
    dxtestsys                           snmp_snmp_severity             WARNING
    dxtestsys                           snmp_status                    Disabled
    dxtestsys                           syslog_servers
    dxtestsys                           syslog_severity                WARNING
    dxtestsys                           syslog_status                  Disabled
    dxtestsys                           time_ntp_server
    dxtestsys                           time_ntp_status                Disabled
    dxtestsys                           time_timezone                  US/Pacific
