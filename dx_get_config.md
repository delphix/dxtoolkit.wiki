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
    Landshark5sys                       DNS server                     172.16.180.2
    Landshark5sys                       DNS Domain                     localdomain
    Landshark5sys                       SNMP Status                    Disabled
    Landshark5sys                       SNMP Servers
    Landshark5sys                       SNMP Severity                  WARNING
    Landshark5sys                       NTP Servers                    Europe.pool.ntp.org
    Landshark5sys                       NTP Status                     Enabled
    Landshark5sys                       SMTP Server                    N/A
    Landshark5sys                       SMTP Status                    Disabled
    Landshark5sys                       Syslog Status                  Disabled
    Landshark5sys                       Syslog Servers
    Landshark5sys                       Syslog severity                WARNING
    Landshark5sys                       LDAP status                    Enabled
    Landshark5sys                       LDAP server 1 name             1.2.3.4
    Landshark5sys                       LDAP server 1 port             389
    Landshark5sys                       LDAP server 1 use SSL          false
    Landshark5sys                       LDAP server 1 authentication   SIMPLE
