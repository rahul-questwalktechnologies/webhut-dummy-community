<?php
	  
		  include_once(APPLICATION_PATH ."/application/modules/Seaocore/views/scripts/_invite.tpl");
	?>

<?php 
   //Render invite statistic widget:

  echo $this->content()->renderWidget("Seaocore.seaocores-invitestatistics", array("task" => 'refferal', "invite_type" => 'user_invite'));?>


<script type="text/javascript">

  
window.addEventListener('DOMContentLoaded', function () { 
  if(scriptJquery('#suggestion_invite_statistics').length)
    scriptJquery('#suggestion_invite_statistics').addClass('active');

}); 
</script>
     