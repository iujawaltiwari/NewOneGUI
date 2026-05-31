<?php
# VERM_stylesheet.php - Vicidial Enhanced Reporting stylesheet
#
# CSS/PHP file that uses the system-defined screen colors to display report elements
#
# Copyright (C) 2022  Matt Florell <vicidial@gmail.com>, Joe Johnson <joej@vicidial.com>    LICENSE: AGPLv2
# 
# CHANGELOG:
# 220825-1603 - First build
# 230123-1825 - Changed require statements to local files
#

require("dbconnect_mysqli.php");
require("functions.php");
header("Content-type: text/css");

require("screen_colors.php");
?>
div.help_info {position:absolute; top:0; left:0; display:none;}

