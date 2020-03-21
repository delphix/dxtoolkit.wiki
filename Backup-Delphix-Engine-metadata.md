Backup of Delphix Engine metadata include only metadata related to objects and not Delphix Engine configuration itself. Dxtoolkit can backup users, polices, templates and operation templates and can generate a scripts to recreate other objects like environments, dSources and VDB’s. 

Please note that passwords are not exported and are set to default values like:
* password for Delphix users
* ChangeMe for Environment users 
* ChangeMeDB for Database users
* Change_Me for Oracle multi-tenant container users

Metadata backup steps:

1. Backup users

        dx_get_users -d SourceEngine -export /backupdir/users.csv -profile /backupdir/profile.csv
2. Backup policy

        dx_get_policy.pl -d SourceEngine -export -outdir /backupdir -mapping /backupdir/policy.mapping
3. Backup templates

         dx_get_template -d SourceEngine -export -outdir /backupdir
4. Backup operation templates

        dx_get_op_template -d SourceEngine -exportHook -outdir /backupdir
5. Generate environments script

        dx_get_env –d Landshark5 -backup /backupdir

6. Generate script for all dSources and VDB

        dx_get_db_env -d Landshark5 -backup /backupdir
