<?php
/**
* SocialEngine
*
* @category   Application_Extensions
* @package    Advancedactivity
* @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
* @license    http://www.socialengineaddons.com/license/
* @version    $Id: buysell.tpl 6590 2012-26-01 00:00:00Z SocialEngineAddOns $
* @author     SocialEngineAddOns
*/
?>
<?php
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
//$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>

<script type="text/javascript">
  SmoothboxSEAO.addScriptFiles.push("https://maps.googleapis.com/maps/api/js?libraries=places&key=<?php echo $apiKey ?>");
  en4.core.runonce.add(function () {
    new google.maps.places.Autocomplete(document.getElementById('place'));
  });
  var showPreviewBuySellOptions = function () {
    var ulImage = scriptJquery('#file-element').find("ul");
    console.log(ulImage);
    scriptJquery('#compose-sell-body').html( "Product <strong>" + scriptJquery('#title').value + "</strong> is available at <a href='javascript:void(0)'> " + scriptJquery('#place').value )
            + "</a> <br />" +
            scriptJquery('#uploaded-images').innerHTML
            ;
    //scriptJquery('#advancedactivity_post_buysell_options').css( 'display', 'none' );
    SmoothboxSEAO.close();
  }
</script>

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function () {

  });

</script>
<div class="global_form_popup">
  <?php  echo $this->form->render($this); ?>
</div>	
<style type="text/css">
  .settings #file-label{
    width: 0;
  }
</style>
