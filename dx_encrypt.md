# SYNOPSIS

    dx_encrypt.pl -plainconfig|p non_encrypted_config -encryptedconfig|e encrypted_config [-help] [-version]

# DESCRIPTION

Encrypt config file. Put a plain password with plain configuration file and add parameter encrypted set to true. Only entries with parameter encrypted set to "true" will be encrypted.
Encrypted\_config\_file is encrypted configuration file which should be distributed with dxtoolkit.

ex.
dx\_encrypt -plainconfig dxtools.conf.plain -encryptedconfig dxtools.conf

# ARGUMENTS

- **-plainconfig|p file**
Non encrypted config file
- **-encryptedconfig|e file**
Encrypted config file

# OPTIONS

- **-help**          
Print this screen
- **-debug**
Turn on debugging
