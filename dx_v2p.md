# SYNOPSIS

    dx_v2p   [ -engine|d <delphix identifier> | -all ] 
               -sourcename src_name  
               -dbname db_name 
               -environment environment_name 
               -type oracle|mssql 
               -envinst OracleHome/MSSQLinstance
               -targetDirectory target_directory 
             [ -timestamp LATEST_SNAPSHOT|LATEST_POINT|time_stamp]
             [ -template template_name] 
             [ -mapfile mapping_file]  
             [ -instname SID] 
             [ -uniqname db_unique_name] 
             [ -archiveDirectory arch_directory] 
             [ -dataDirectory data_dir]
             [ -externalDirectory external_dir] 
             [ -tempDirectory temp_dir]
             [ -help] 
             [ -debug]

# DESCRIPTION

Run virtual to physical process of database specified by sourcename into specified environment

# ARGUMENTS

## Delphix Engine selection - if not specified a default host(s) from dxtools.conf will be used.

- **-engine|d**
Specify Delphix Engine name from dxtools.conf file
- **-all**
Display databases on all Delphix appliance

## V2P arguments

- **-type**
Type (oracle|mssql)
- **-sourcename**
dSource/VDB Name
- **-targetDirectory**
Target directory 
- **-dbname**
Target database name
- **-timestamp**
Time stamp for export format (YYYY-MM-DD HH24:MI:SS) or LATEST\_POINT or LATEST\_SNAPSHOT
Default is LATEST\_SNAPSHOT
- **-environment**
Target environment name
- **-envinst**
Target environment Oracle Home or MS SQL server instance
- **-template**
Target VDB template name (for Oracle)
- **-mapfile**
Target VDB mapping file (for Oracle)
- **-instname**
Target VDB instance name (for Oracle)
- **-uniqname**
Target VDB db\_unique\_name (for Oracle)
- **-archiveDirectory**
Archive log directory
- **-dataDirectory**
Datafiles directory
- **-externalDirectory**
External directory
- **-temp**
Temp directory

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging
