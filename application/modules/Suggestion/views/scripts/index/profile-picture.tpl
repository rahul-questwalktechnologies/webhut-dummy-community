<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Suggestion
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: profile-picture.tpl 2010-08-17 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
  $this->headScript()
    ->appendFile($this->layout()->staticBaseUrl . 'externals/cropper/cropper.js');
  $this->headLink()
    ->appendStylesheet($this->layout()->staticBaseUrl . 'externals/cropper/cropper.css');
?>
<div class="global_form suggestion-profile-image">
	<div>
		<div>
			<?php
			  $this->headScript()
			    ->appendFile($this->layout()->staticBaseUrl.'externals/jQuery/jquery.min.js');
			?>
			<h4><?php echo $this->translate("Suggest profile picture for ") . $this->displayname; ?></h4>
			<?php
			  	// Big Image 
			    if (isset($this->image_name)){
			      echo '<img src="' . $this->layout()->staticBaseUrl . 'public/temporary/p_' . $this->image_name . '" alt="" id="lassoImg" />';
			    }
			    else
			      echo '<img src="'. $this->layout()->staticBaseUrl . 'application/modules/User/externals/images/nophoto_user_thumb_profile.png" alt="" id="lassoImg" />';
			 ?>

			<br/>
  		<div id="thumbnail-controller" class="thumbnail-controller"></div>
		  <script type="text/javascript">
		    var loader = scriptJquery.crtEle(('img',{ src:'<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif'});
		    var orginalThumbSrc;
		    var originalSize;
		    var lassoCrop;
		
		    var lassoSetCoords = function(coords)
		    {
		            scriptJquery('#coordinates').val(coords.x1 + ':' + coords.y1 + ':' + coords.width + ':' + coords.height);
		    }
		    var myLasso;
		    var lassoStart = function()
		    {
		      if( !orginalThumbSrc ) orginalThumbSrc = scriptJquery('#previewimage').attr('src');

		      scriptJquery('#lassoImg').cropper({
		        preview : ".preview-thumbnail",
		        done: lassoSetCoords
		      });

		      originalSize = scriptJquery("#lassoImg");
		      var sourceImg = scriptJquery('#lassoImg').attr("src");
		      scriptJquery('#previewimage').attr("src",scriptJquery('#lassoImg').attr("src"));
		      scriptJquery('#coordinates').val(10 + ':' + 10 + ':' + 58+ ':' + 58);

		      scriptJquery('#thumbnail-controller').html('<a href="javascript:void(0);" onclick="lassoEnd();"><?php echo $this->translate('Apply Changes');?></a>');
		    }

		    var uploadPhoto =function(){
		      scriptJquery('#uploadPhoto').val(true);
		      scriptJquery('#thumbnail-controller').html("<div><img class='loading_icon' src='application/modules/Seaocore/externals/images/core/loading.gif'/><?php echo $this->translate('Loading...');?></div>");
		      scriptJquery('#EditPhoto').trigger("submit");
		      scriptJquery('#Filedata-wrapper').html("");
		    }

		    var lassoEnd = function(){
		      scriptJquery('#lassoImg').css('display', 'block');
		      scriptJquery('#thumbnail-controller').html('<a href="javascript:void(0);" onclick="lassoStart();"><?php echo $this->string()->escapeJavascript($this->translate('Edit Profile Photo'));?></a>');
		      scriptJquery('#lassoMask').remove();
		      document.getElementById('EditPhoto').submit();
		    }
		
		  </script>
		  <br>
			<?php echo $this->form->render($this) ?>
			<form method="post" style="margin-top:10px;">
				<input type="hidden" name="image" value="<?php echo $this->image_name; ?>" />
		  	<button type="submit" id="done" name="done"><?php echo $this->translate("Suggest Photo"); ?></button> <?php echo $this->translate("or"); ?> <a href="javascript:void(0);" onclick="parent.Smoothbox.close();"><?php echo $this->translate("Cancel") ?></a>
		 	</form>
 		</div>
 	</div>
</div>
<script type="text/javascript">
var catdiv = document.getElementById('current-wrapper'); 
 var catarea = catdiv.parentNode;
 catarea.removeChild(catdiv);
</script>
