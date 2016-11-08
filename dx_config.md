# SYNOPSIS

    dx_config.pl -convert todxconf|tocsv -csvfile file.csv -configfile dxtools.conf [-help] [-version]

# DESCRIPTION

Convert a csv file into DXTOOLKIT configuration file (dxtools.conf) or convert configuration file into csv file.
Existing configuration file will be copy into backup file.

ex.

    dx_config.pl -convert todxconf -csvfile dxtools.csv -configfile dxtools.conf

# ARGUMENTS

- **-convert**
Specify a conversion direction
- **-csvfile**
CSV file name
- **-configfile**
config file name

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging

# EXAMPLES

Create CSV from dxtools.conf

    dx_config -convert tocsv -csvfile new.csv -configfile dxtools.conf 
    New csv file new.csv created.
    

Create dxtools.conf from CSV file 

    dx_config -convert todxconf -csvfile new.csv -configfile dxtools.conf
    New config file dxtools.conf created.
