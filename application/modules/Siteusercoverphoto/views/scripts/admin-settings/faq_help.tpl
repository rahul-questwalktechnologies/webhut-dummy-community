<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepageintegration
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: faq_help.php 2012-31-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript">  
  function faq_show(id) {
    if(document.getElementById(id).style.display == 'block') {
      document.getElementById(id).style.display = 'none';
    } else {
      document.getElementById(id).style.display = 'block';
    }
  }
  <?php if($this->faq_id): ?>
  window.addEvent('domready',function(){
    faq_show('<?php echo $this->faq_id ; ?>');
  });
  <?php endif; ?>
</script>

<?php $i=1; ?>
<div class="admin_seaocore_files_wrapper">
	<ul class="admin_seaocore_files seaocore_faq">
    <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate('I want to configure custom profile fields to be shown on various pages of my site. How can I do this in Mobile, Tablet and Full site?');?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
				<div class="code"><?php echo $this->translate('To configure custom profile fields on various pages, please follow the steps below:');?></div>
				 <p>
          <b><?php echo $this->translate("Step 1:") ?></b>
				 </p>
         <div class="code">
					 <?php $url= $this->url(array('module' => 'user', 'controller' => 'fields'), 'admin_default', true) ?>
					 <?php echo $this->translate('Go to Profile Questions by %1$s.', "<a href='$url' target='_blank'>clicking here</a>");?>
         </div>
         <br />
					<p>
            <b><?php echo $this->translate("Step 2:") ?></b>
					</p>
         <div class="code">
					 <?php echo $this->translate("Edit the Questions and choose appropriate options for the setting in the dropdown SHOW IN WIDGETS DISPLAYING USER PROFILE FIELDS IN FULL SITE, MOBILE AND TABLET?");?>
         </div>
					<p>
            <b><?php echo $this->translate("Step 3:") ?></b>
					</p>
         <div class="code">
					 <?php echo $this->translate("Choose number of profile fields to be shown in the full site, mobile and tablet from the widgets mention below:");?>
           <?php echo $this->translate("a) For Full site: USER COVER PHOTO AND INFORMATION");?>
           <?php echo $this->translate("b) For Mobile: User Cover Photo, Information and Profile Fields");?>
				   <?php echo $this->translate("c) For Tablet: User Cover Photo, Information and Profile Fields");?>
         </div>
			</div>
		</li>
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate('In the "User Cover Photo and Information" widget, all the tabs are not rendering on my full site. What should I do?');?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
         <div class="code">
					 <?php echo $this->translate('Go to the Layout Editor section from the admin panel of your site. Open the Member Profile page from Editing section. Now, edit the tab container and select the number of tabs to be shown in "User Cover Photo and Information" widget.');?>
         </div>
			</div>
		</li>
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate('The CSS of this plugin is not coming on my site. What should I do?');?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
         <div class="code">
					 <?php echo $this->translate("Please enable the 'Development Mode' for your site from the Admin homepage and then check the page which was not coming fine. It should now seem fine. Now you can again change the system mode to 'Production Mode'.");?>
         </div>
			</div>
		</li>
    <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate('Why "Tab Placement" and "Full Width" settings are not working for Collage and Transparent Outer Tabbed Templates?');?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
         <div class="code">
					 <?php echo $this->translate("These two templates are designed in a fixed structure with full width only. That’s why, “Tab Placement” and “Full Width” settings are not working for Collage and Transparent Outer Tabbed Templates.");?>
         </div>
			</div>
		</li>
    <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate('The cover photo content like profile picture, editing options, settings, etc are not coming up fine on my site. What could be the possible reason?');?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
         <div class="code">
					 <?php echo $this->translate("The height of the cover photo can be the reason. For every template there is a certain minimum height below which the cover photo content will not display fine. The minimum height required for all the three templates is given below
Transparent Outer Tabbed Template- 300px;
Default Template- min height- 300px; 
Collage Template- 550px;");?>
         </div>
			</div>
		</li>
    <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate('How can I restrict the cover photo upload option to few users only?');?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
         <div class="code">
					 <?php echo $this->translate("You can restrict the cover photo upload option to few users on the basis of member levels from the “Member Level Settings” tab. Also, you can upload default cover photos for various member levels.");?>
         </div>
			</div>
		</li>
    <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate('I have enabled Collage Template for the user profiles on my site, still default template is showing up in the info tooltip of the feeds. What can be the reason?');?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
         <div class="code">
					 <?php echo $this->translate("Since Collage and Transparent Outer Tabbed Template are designed with full width. Hence tooltip will display the current cover photo in default template only despite of the template set on the member profile page.");?>
         </div>
			</div>
		</li>
    <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate('How can I enable Collage Template for mobile view using Mobile / Tablet Plugin?');?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
         <div class="code">
					 <?php echo $this->translate("For Mobile / Tablet Plugin, only Default Template will work.");?>
         </div>
			</div>
		</li>
    <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate('How all the three templates will look in different handsets?');?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
         <div class="code">
					 <?php echo $this->translate("All the three templates are completely responsive for all the screen sizes.");?>
         </div>
			</div>
		</li>


    <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate("If I am placing the 'User Cover Photo and Information' widget in 2 columns with full width setting, display is not coming up fine. What can be the possible reason?");?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
         <div class="code">
           <?php $layoutUrl = $this->url(array('module' => 'core', 'controller' => 'content'), 'admin_default', true) ?>
					 <?php echo $this->translate('"User Cover Photo and Information widget" should be placed in 1 column view only for the full width setting to work. Please change the column layout from the %1$s.', "<a href='$layoutUrl' target='_blank'>Layout Editor</a>");?>
         </div>
			</div>
		</li>

    <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_<?php echo $i; ?>');"><?php echo $this->translate("In 2 column view and 'Collage Template' the display of collage is not appearing fine. What should I do?");?></a>
			<div class='faq' style='display: none;' id='faq_<?php echo $i++; ?>'>
         <div class="code">
					 <?php echo $this->translate("You need to place the 'User Cover Photo and Information' in 1 column view for the 'Collage Template' to work. For 2 Column view, you can opt for the other 2 templates 'Default Template' or 'Transparent Outer Tabbed Template'.");?>
         </div>
			</div>
		</li>
	</ul>
</div>