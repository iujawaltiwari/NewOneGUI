<?php
require("dbconnect_mysqli.php");
require("functions.php");


$PHP_AUTH_USER=$_SERVER['PHP_AUTH_USER'];
$PHP_AUTH_PW=$_SERVER['PHP_AUTH_PW'];
$PHP_SELF=$_SERVER['PHP_SELF'];


//~ $stmt = "SELECT use_non_latin,webroot_writable,enable_languages,language_method,qc_features_active,allow_web_debug FROM system_settings;";
//~ $rslt=mysql_to_mysqli($stmt, $link);
//~ #if ($DB) {echo "$stmt\n";}
//~ $ss_conf_ct = mysqli_num_rows($rslt);
//~ if ($ss_conf_ct > 0)
        //~ {
        //~ $row=mysqli_fetch_row($rslt);
        //~ $non_latin =                                    $row[0];
        //~ $webroot_writable =                             $row[1];
        //~ $SSenable_languages =                   $row[2];
        //~ $SSlanguage_method =                    $row[3];
        //~ $SSqc_features_active =                 $row[4];
        //~ $SSallow_web_debug =                    $row[5];
        //~ }
?>
