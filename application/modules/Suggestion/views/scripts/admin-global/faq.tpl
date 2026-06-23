<?php
 /**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package	Mapprofiletypeleve
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license	http://www.socialengineaddons.com/license/
 * @version	$Id: faq.tpl 2010-09-06 9:40:21Z SocialEngineAddOns $
 * @author 	SocialEngineAddOns
 */
?>
<h2><?php echo $this->translate('Suggestions / Recommendations Plugin')?></h2>
<?php if( engine_count($this->navigation) ): ?>
	<div class='tabs'>
		<?php	echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
	</div>
<?php endif; ?>
<script type="text/javascript">
  function faq_show(id) {
     if (scriptJquery("#"+ id).css('display') == 'block') {
        scriptJquery("#"+ id).css('display','none');
      } else {
        scriptJquery("#"+ id).css('display','block');
      }
  }
</script>
<div class="admin_seaocore_files_wrapper">
	<ul class="admin_seaocore_files seaocore_faq">
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_1');"><?php echo $this->translate("Q. I am getting the error : 'failed to open stream: HTTP request failed!' while trying to upload csv/text file content; what should I do ?");?></a>
			<div class='faq' style='display: none;' id='faq_1'>
				<?php 	$link_phpinfo = "<a href='" . Zend_Controller_Front::getInstance()->getBaseUrl() . "/admin/system/php' 	style='color:#5BA1CD;'>http://" . 			$_SERVER['HTTP_HOST'] . Zend_Controller_Front::getInstance()->getBaseUrl() . "/admin/system/php</a>";
					echo $this->translate("Ans : You should ask your server administrator to check your server's php.ini PHP configuration file for 'allow_url_fopen' to be 'on' and 'user_agent' to have some values listed in it.It should be listed here. %s This should resolve the issue.",$link_phpinfo);?>
			</div>
		</li>	
		
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_3');"><?php echo $this->translate("Q.The CSS of this plugin is not coming on my site. What should I do ?");?></a>
			<div class='faq' style='display: none;' id='faq_3'>
				<?php echo $this->translate("Please enable the 'Development Mode' system mode for your site from the Admin homepage and then check the page which was not coming fine. It should now seem fine. Now you can again change the system mode to 'Production Mode'.");?>
			</div>
		</li>

		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_4');"><?php echo $this->translate("Q: I have a 3rd party content module installed on my website. How can I integrate it with this plugin such that suggestions of its content are displayed ? ");?></a>
			<div class='faq' style='display: none;' id='faq_4'>
				<?php echo $this->translate("You can configure such an integration for any 3rd party content plugin from the Manage Modules section of this plugin. ");?>
			</div>
		</li>

		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_5');"><?php echo $this->translate("Q: I want to display recommended items of a content type in widget. How can I do this?");?></a>
			<div class='faq' style='display: none;' id='faq_5'>
				<?php echo $this->translate("You can do this by first placing the “Recommendations (selected content)? widget at the desired location from the Layout Editor, and then choosing the content type after clicking on the 'edit'? link for the widget and configuring settings available there.");?>
			</div>
		</li>
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_15');"><?php echo $this->translate("Q:Why invite service of facebook is not working as previously ?");?></a>
			<div class='faq' style='display: none;' id='faq_15'>
				<?php echo $this->translate("Before we used to select “Games” as category for our Facebook apps because Facebook allows apps with only “Games” category to use invite feature where a list of Facebook friends is fetched at user’s end from where he can select multiple friends to send invite message to them. But now, it is not possible to select “Games” as category for the apps which are actually not games, because Facebook will not approve that app, so, now we have made the use of “Send Dialogue” to send invite message to Facebook friends. Using Send Dialogue, a pop-up will open up which will allow you to enter the name of your Facebook friends to whom you want to send the invite message. You can add multiple friends to the field “Send To” to send them invite message.");?>
			</div>
		</li>
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_25');"><?php echo $this->translate("Q: Do I need to submit any permissions for working of Facebook Invite functionality?");?></a>
			<div class='faq' style='display: none;' id='faq_25'>
				<?php echo $this->translate("No, you just need to configure a basic Facebook app with required Redirect URL added to the app for the functioning of Invite Facebook friends feature.");?>
			</div>
		</li>
	</ul>
</div>