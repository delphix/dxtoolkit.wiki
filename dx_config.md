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
