<?php 
	$action = Zend_Controller_Front::getInstance()->getRequest()->getActionName();
  $advancedactivity_feed_highlighted_color = $this->value;
	$template_id = Zend_Controller_Front::getInstance()->getRequest()->getParam('template_id', null);
  if($action == 'edit-template' && is_numeric($template_id)) {
    $templates = Engine_Api::_()->getDbtable('templates','sitesubscription')->find($template_id)->current();
  
  
    if(!empty($templates->$this->name)) {
      $advancedactivity_feed_highlighted_word_color = $templates->advancedactivity_feed_highlighted_word_color;
    }
  }
?>
<!-- UPGRADE_MODIFICATIONS_START -->
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function(){
      scriptJquery('#myRainbow<?php echo $this->order ?>').minicolors({
        format:'hex',
        defaultValue: '<?php echo $advancedactivity_feed_highlighted_color?>',
        change: function(color) {
          scriptJquery('#<?php echo $this->name ?>').val(this.value);
        }
      });
   });
</script>
<!-- UPGRADE_MODIFICATIONS_ENDS -->
<?php

echo '
<div id="'.$this->name.'-wrapper" class="form-wrapper">
	<div id="'.$this->name.'-label" class="form-label">
		<label for="'.$this->name.'" class="optional">
			' . $this->translate("$this->label") . '
		</label>
	</div>
	<div id="sdsd -element" class="form-element">
		<p class="description">' . $this->translate("$this->description") . '</p>
		<input name="'.$this->name.'" id="'.$this->name.'" value=' . $advancedactivity_feed_highlighted_color . ' type="text">
		<input name="myRainbow'.$this->order.'" id="myRainbow'.$this->order.'" src="'. $this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/rainbow.png" link="true" type="image">
	</div>
</div>
'
?>