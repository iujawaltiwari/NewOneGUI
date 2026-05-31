<meta charset="utf-8">
<meta http-equiv="Content-type" content="text/html; charset=utf-8" />
<meta name="apple-mobile-web-app-capable" content="yes" />
<META HTTP-EQUIV="Pragma" CONTENT="no-cache">

<!-- Bootstrap core CSS -->
        
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
		<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
<!--
        <link href="css/style.css" rel="stylesheet" />
-->
        <link href="./agent/css/style_new_theme.css" rel="stylesheet" />
<?php

# welcome.php - VICIDIAL welcome page
#
# Copyright (C) 2008  Matt Florell <vicidial@gmail.com>    LICENSE: AGPLv2
#
require("./admin/dbconnect_mysqli.php");
require("./admin/functions.php");


$stmt = "SELECT user_count,expiry_date,show_date FROM ats_settings;";
$rslt=mysql_to_mysqli($stmt, $link);

if ($DB) {echo "$stmt\n";}
$qm_conf_ct = mysqli_num_rows($rslt);
if ($qm_conf_ct > 0)
  {
  $row=mysqli_fetch_row($rslt);
  $user_count =$row[0];
  $expiry_date =$row[1];
  $show_date=$row[2];
  $alert_date =date('Y-m-d', strtotime("-5 day", strtotime($show_date)));

    $date1_ts = strtotime(date('Y-m-d'));
    $date2_ts = strtotime($expiry_date);
    $diff = $date2_ts - $date1_ts;
    $days=round($diff / 86400);
  }
 
$stmt = "SELECT use_non_latin,enable_queuemetrics_logging,enable_vtiger_integration,qc_features_active,outbound_autodial_active,sounds_central_control_active,enable_second_webform,user_territories_active,custom_fields_enabled,admin_web_directory,webphone_url,first_login_trigger,hosted_settings,default_phone_registration_password,default_phone_login_password,default_server_password,test_campaign_calls,active_voicemail_server,voicemail_timezones,default_voicemail_timezone,default_local_gmt,campaign_cid_areacodes_enabled,pllb_grouping_limit,did_ra_extensions_enabled,expanded_list_stats,contacts_enabled,alt_log_server_ip,alt_log_dbname,alt_log_login,alt_log_pass,tables_use_alt_log_db,call_menu_qualify_enabled,admin_list_counts,allow_voicemail_greeting,svn_revision,allow_emails,level_8_disable_add,pass_key,pass_hash_enabled,disable_auto_dial,country_code_list_stats,frozen_server_call_clear,active_modules,allow_chats,enable_languages,language_method,meetme_enter_login_filename,meetme_enter_leave3way_filename,enable_did_entry_list_id,enable_third_webform,default_language,user_hide_realtime_enabled,log_recording_access,alt_ivr_logging,admin_row_click,admin_screen_colors,ofcom_uk_drop_calc,agent_screen_colors,script_remove_js,manual_auto_next,user_new_lead_limit,agent_xfer_park_3way,agent_soundboards,web_loader_phone_length,agent_script,enable_auto_reports,enable_pause_code_limits,enable_drop_lists,allow_ip_lists,system_ip_blacklist,hide_inactive_lists,allow_manage_active_lists,expired_lists_inactive,did_system_filter,enable_gdpr_download_deletion,mute_recordings,user_admin_redirect,list_status_modification_confirmation,sip_event_logging,call_quota_lead_ranking,enable_second_script,enable_first_webform,recording_buttons FROM system_settings;";
$rslt=mysql_to_mysqli($stmt, $link);
if ($DB) {echo "$stmt\n";}
$qm_conf_ct = mysqli_num_rows($rslt);
if ($qm_conf_ct > 0)
	{
	$row=mysqli_fetch_row($rslt);
	
	$non_latin =							$row[0];
	$SSenable_queuemetrics_logging =		$row[1];
	$SSenable_vtiger_integration =			$row[2];
	$SSqc_features_active =					$row[3];
	$SSoutbound_autodial_active =			$row[4];
	$SSsounds_central_control_active =		$row[5];
	$SSenable_second_webform =				$row[6];
	$SSuser_territories_active =			$row[7];
	$SScustom_fields_enabled =				$row[8];
	$SSadmin_web_directory =				$row[9];
	$SSwebphone_url =						$row[10];
	$SSfirst_login_trigger =				$row[11];
	$SShosted_settings =					$row[12];
	$SSdefault_phone_registration_password =$row[13];
	$SSdefault_phone_login_password =		$row[14];
	$SSdefault_server_password =			$row[15];
	$SStest_campaign_calls =				$row[16];
	$SSactive_voicemail_server =			$row[17];
	$SSvoicemail_timezones =				$row[18];
	$SSdefault_voicemail_timezone =			$row[19];
	$SSdefault_local_gmt =					$row[20];
	$SScampaign_cid_areacodes_enabled =		$row[21];
	$SSpllb_grouping_limit =				$row[22];
	$SSdid_ra_extensions_enabled =			$row[23];
	$SSexpanded_list_stats =				$row[24];
	$SScontacts_enabled =					$row[25];
	$SSalt_log_server_ip =					$row[26];
	$SSalt_log_dbname =						$row[27];
	$SSalt_log_login =						$row[28];
	$SSalt_log_pass =						$row[29];
	$SStables_use_alt_log_db =				$row[30];
	$SScall_menu_qualify_enabled =			$row[31];
	$SSadmin_list_counts =					$row[32];
	$SSallow_voicemail_greeting =			$row[33];
	$SSsvn_revision =						$row[34];
	$SSallow_emails =						$row[35];
	$SSlevel_8_disable_add =				$row[36];
	$SSpass_key =							$row[37];
	$SSpass_hash_enabled =					$row[38];
	$SSdisable_auto_dial =					$row[39];
	$SScountry_code_list_stats =			$row[40];
	$SSfrozen_server_call_clear =			$row[41];
	$SSactive_modules =						$row[42];
	$SSallow_chats =						$row[43];
	$SSenable_languages =					$row[44];
	$SSlanguage_method =					$row[45];
	$SSmeetme_enter_login_filename =		$row[46];
	$SSmeetme_enter_leave3way_filename =	$row[47];
	$SSenable_did_entry_list_id =			$row[48];
	$SSenable_third_webform =				$row[49];
	$SSdefault_language =					$row[50];
	$SSuser_hide_realtime_enabled =			$row[51];
	$SSlog_recording_access =				$row[52];
	$SSalt_ivr_logging =					$row[53];
	$SSadmin_row_click =					$row[54];
	$SSadmin_screen_colors =				$row[55];
	$SSofcom_uk_drop_calc =					$row[56];
	$SSagent_screen_colors =				$row[57];
	$SSscript_remove_js =					$row[58];
	$SSmanual_auto_next =					$row[59];
	$SSuser_new_lead_limit =				$row[60];
	$SSagent_xfer_park_3way =				$row[61];
	$SSagent_soundboards =					$row[62];
	$SSweb_loader_phone_length =			$row[63];
	$SSagent_script =						$row[64];
	$SSenable_auto_reports =				$row[65];
	$SSenable_pause_code_limits =			$row[66];
	$SSenable_drop_lists =					$row[67];
	$SSallow_ip_lists =						$row[68];
	$SSsystem_ip_blacklist =				$row[69];
	$SShide_inactive_lists =				$row[70];
	$SSallow_manage_active_lists =			$row[71];
	$SSexpired_lists_inactive =				$row[72];
	$SSdid_system_filter =					$row[73];
	$SSenable_gdpr_download_deletion =		$row[74];
	$SSmute_recordings =					$row[75];
	$SSuser_admin_redirect =				$row[76];
	$SSlist_status_modification_confirmation =	$row[77];
	$SSsip_event_logging =					$row[78];
	$SScall_quota_lead_ranking =			$row[79];
	$SSenable_second_script =				$row[80];
	$SSenable_first_webform =				$row[81];
	$SSrecording_buttons =					$row[82];
	}
$PHP_AUTH_USER=$_SERVER['PHP_AUTH_USER'];
$stmt="SELECT selected_language,user_admin_redirect_url from vicidial_users where user='$PHP_AUTH_USER';";
if ($DB) {echo "|$stmt|\n";}
$rslt=mysql_to_mysqli($stmt, $link);
$sl_ct = mysqli_num_rows($rslt);
if ($sl_ct > 0)
	{
	$row=mysqli_fetch_row($rslt);
	$VUselected_language =		$row[0];
	$VUuser_admin_redirect_url = $row[1];
	}



//~ echo "<title>"._QXZ('Contact Center Welcome')."</title>\n";
//~ echo "</head>\n";
//~ echo "<BODY BGCOLOR=WHITE MARGINHEIGHT=0 MARGINWIDTH=0 class='texture'>\n";
//~ echo "<div id='cl-wrapper' class='login-container'><div class='middle-login'><div class='block-flat'><div class='header'><h3 class='text-center'>
    //~ <img style='width:35%' alt='logo' src='images/logo.png'></img>
//~ </h3></div><div>";
//~ echo '<form class="form-horizontal" style="margin-bottom: 0px !important;">';
//~ echo '<div class="content"><h4 class="title">'._QXZ('Welcome').'
//~ </h4><div class="form-group"><div class="col-md-11" style="padding-bottom: 15px;">';
//~ echo "<a href=\"../agent/centrixplus.php\" class='custom_a_link' style='font-family: Roboto lighter,sans-serif; font-size: 13.5px;'>"._QXZ('Agent Login')."</a></div> \n";
//~ echo '<div class="col-md-11"  style="padding-bottom: 15px;">';
//~ echo "<a href=\"../agent/timeclock.php?referrer=welcome\" class='custom_a_link'  style='font-family: Roboto lighter,sans-serif; font-size: 13.5px;'>"._QXZ('Timeclock')."</a></div>\n";
//~ echo '<div class="col-md-11"  style="padding-bottom: 15px;">';
//~ echo "<a href=\"../admin/admin.php\" class='custom_a_link' style='font-family: Roboto lighter,sans-serif; font-size: 13.5px;'>"._QXZ('Administration')."</a></div>\n";
//~ echo "</div></div></FORM>\n\n";
//~ echo '</div></div></div></div>';
//~ echo "</body>\n\n";
//~ echo "</html>\n\n";






		echo "<title>"._QXZ("BTBIZ LIMITED")."</title>\n";
		echo "<meta name='viewport' content='width=device-width'>";
		echo "<meta charset='utf-8'>";
		echo "<meta http-equiv='X-UA-Compatible' content='IE=edge'>";
		echo "</head>\n";
        echo "<body class=\"texture\" onresize=\"browser_dimensions();\" onload=\"browser_dimensions();\">\n";


//style

		
		//New design start

   ////newDev
   
   echo '<div style="width:100%; display:flex; align-items:center; justify-content:space-between; padding:20px 35px 20px 10px; box-sizing:border-box; background:#f8fafc;">';

// Logo (left)
echo '<div style="flex:0 0 auto;">';
echo '<img src="./admin/images/'._QXZ("logo.png").'" alt="BTBIZ LTD" style="width:190px; border-radius:20px; box-shadow:0 8px 16px rgba(0,0,0,0.07); background:#f8fafc;">';
echo '</div>';

// Visit Us link (right) with popup
echo '<div style="flex:0 0 auto; text-align:right; position:relative;">';
echo '<a href="javascript:void(0);" id="visitUsLink" style="cursor:pointer; font-weight:bold; color:#1976d2; text-decoration:underline; font-size:16px;">Visit Us</a>';
echo '<div id="visitUsPopup" style="
    display:none;
    position:absolute;
    right:0;
    margin-top:8px;
    background:#fff;
    border:1px solid #d4d8dd;
    box-shadow:0 8px 32px rgba(44,62,80,0.13);
    border-radius:7px;
    z-index:9999;
    width:145px;
    font-family:Arial,sans-serif;
">';
echo '<div style="padding:10px 18px; cursor:pointer; font-size:15px; color:#1976d2;"
     onmouseover="this.style.backgroundColor=\'#f3f5f8\';"
     onmouseout="this.style.backgroundColor=\'transparent\';"
     onclick="window.open(\'https://btbizltd.com/\', \'_blank\'); document.getElementById(\'visitUsPopup\').style.display = \'none\';">
    For US
</div>';
echo '<div style="padding:10px 18px; cursor:pointer; font-size:15px; color:#1976d2;"
     onmouseover="this.style.backgroundColor=\'#f3f5f8\';"
     onmouseout="this.style.backgroundColor=\'transparent\';"
     onclick="document.getElementById(\'visitUsPopup\').style.display = \'none\'; alert(\'UK option coming soon!\');">
    For UK
</div>';
echo '</div>';
echo '</div>'; // End Visit Us container

echo '</div>'; // End header bar

// Inline JS for popup logic
echo '<script>
(function(){
  var link = document.getElementById("visitUsLink");
  var popup = document.getElementById("visitUsPopup");
  link.addEventListener("click", function(e){
    popup.style.display = popup.style.display === "block" ? "none" : "block";
    e.stopPropagation();
  });
  document.addEventListener("click", function(e){
    if(popup.style.display === "block" && !popup.contains(e.target) && e.target !== link){
      popup.style.display = "none";
    }
  });
})();
</script>';



//AgentLogin

echo '<div class="col-sm-6 login-bg hidden-xs">';
    echo '<div class="wrap d-lg-flex d-sm-block" style="">';
        echo '<div class="TextWrap text-center d-flex align-items-center" style="display: flex; flex-direction: column; justify-content: center; align-items: center; height: 100%;">';
            // Logo wrapped in clickable link remains:
            echo '<a href="./agent/agent.php">';
                echo '<img src="admin/images/finalagent-login-brother.png" style="width: 40%;">';
            echo '</a>';
            // Removed Agent Login button here
            echo '<p style="color: #ffff; font-size: 20px; margin-top: 10px;">Keeping you <br>always connected</p>';
        echo '</div>';
    echo '</div>';
echo '</div>';


//AdminLogin
echo '<div class="col-sm-6 login-bg hidden-xs">';
    echo '<div class="wrap d-lg-flex d-sm-block">';
        echo '<div class="TextWrap text-center d-flex align-items-top-left" style="display: flex; flex-direction: column; justify-content: center; align-items: center; height: 100%;">';
            // Make the logo a clickable link:
            echo '<a href="./admin/admin.php">';
                echo '<img src="admin/images/suprreal-logo.png" style="width: 40%;">';
            echo '</a>';
            echo '<p style="color: #fff; font-size: 20px; margin-top: 10px;">Keeping you <br>always connected</p>';
            // Removed the Administration button section here
        echo '</div>';
    echo '</div>';
echo '</div>';


        echo "<div class=\"col-sm-6 main-wrap\" style=\"height: 100vh;\">";
    
      	echo "<div class=\"wrap d-lg-flex d-sm-block\" style=\"\">";
		  
			

		echo "</div>";
	echo "</form>";
	echo "</div>";
	echo "</div>";
		
		echo "</div>\n\n";
		echo "</div>\n";
		echo "</div>\n";
		echo "</div>\n";
		echo "</body>\n\n";
		echo "</html>\n\n";

?>


