<?php 
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Feedback
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: editstat.tpl 2010-07-08 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php  
  $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'externals/jscolor/jscolor.js');
?>
<?php
// $myInput = '#ffffff';
?>
<?php
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitemenu/externals/styles/mooRainbow.css');
?>	

<form method="post" class="global_form_popup">
	<div style="width:450px;height:400px;">
	  <div>
	    <h3><?php echo $this->translate('Edit Status') ?></h3>
	    <table style="clear:both;">
	    	<tr>
	    		<td style="padding:3px;"><?php echo $this->translate('Status :');?></td>
	    		<td style="padding:3px;">
						<input name="id" value="" id="id" type="hidden">
			      <input name="label" id="label" value="<?php echo $this->status->stat_name ?>" class="text" type="text">
	    		</td>
	    	</tr>
	    	<tr valign="top">
	    		<td style="padding:3px;" >
	    			<?php echo $this->translate('Color :');?>
	    		</td>
	    		<td class="feedback-edit-style-admin" style="padding:3px; position: relative;">
	    			<div id="myInput-wrapper" class="form-wrapper">
					<div id="myInput-label" class="form-label">
						<label for="myInput" class="optional">To choose color click on input box</label>
					</div>
					<div id="myInput-element" class="form-element">
						<input name="myInput" id="myInput" value="<?php echo $this->status->stat_color ?>" type="text" class = "SEcolor">
					</div>
				</div>
	    		</td>
	    	</tr>
	    	<tr>
	    		<td></td>
	    		<td style="padding:3px;">
	    			<button name="submit" id="submit" type="submit"><?php echo $this->translate('Save Change');?></button>
	     			<?php echo $this->translate(" or ") ?> <a href='javascript:void(0);' onclick='javascript:parent.Smoothbox.close()'> <?php echo $this->translate("cancel") ?></a> 
	    		</td>
	    	</tr>
	    </table>		
	  </div>
  </div>
</form>

<?php if( @$this->closeSmoothbox ): ?>
	<script type="text/javascript">
	  TB_close();
	</script>
<?php endif; ?>
