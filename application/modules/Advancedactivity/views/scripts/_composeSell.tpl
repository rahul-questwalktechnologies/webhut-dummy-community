<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Album
 * @copyright  Copyright 2006-2010 Webligo Developments
 * @license    http://www.socialengine.net/license/
 * @version    $Id: _composePhoto.tpl 9325 2011-09-27 00:11:15Z john $
 * @author     Sami
 */
?>
<?php if(empty ($this->isAFFWIDGET)) :  return;  endif; ?>
<?php 
    if( !Engine_Api::_()->authorization()->isAllowed('advancedactivity_feed', $this->viewer(), 'aaf_advertise_enable') ) {
      return;
    }
    $allowedModules = Engine_Api::_()->getApi('settings','core')->getSetting('aaf.allowed.buysell.content', array('user'));
    $coreApi = Engine_Api::_()->core();
    if($coreApi->hasSubject()){
        $type = ($coreApi->getSubject()->getType() == 'sitereview_listing') ? 'sitereview_listingtype_' . $coreApi->getSubject()->listingtype_id : $coreApi->getSubject()->getType();
    }else{
        $type = 'user';
    }
    if(!engine_in_array($type,$allowedModules)){
      return;
    }
?>
<?php
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
if($apiKey)
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<?php
  $this->headScript()
    ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Advancedactivity/externals/scripts/composer_sell.js');
  $this->headTranslate(array(
    'Remove', 'Click to remove this entry.',
    'Upload failed', 'Upload Progress ({size})',
    '{name} already added.', 'An error occurred.',
    'FAILED ( {name} ) : {error}', 'Reached Maximum File Uploads',
    'Minimum Files Size Deceeded - {filename} ( {filesize} )',
    'Maximum Files Size Exceeded - {filename} ( {filesize} )',
    'Invalid File Type - %s (%s)',
  ));
  $attachMax = $this->composerType == 'activity' ? Engine_Api::_()->authorization()->getPermission($this->viewer()->level_id, 'album', 'attach_max') : 1;
?>
   <?php  
          if(Engine_Api::_()->hasModuleBootstrap('sitemulticurrency')){
                $currency = Engine_Api::_()->sitemulticurrency()->getSelectedCurrency(1);
          }else {
                $currency = Engine_Api::_()->getApi('settings', 'core')->getSetting('payment.currency', 'USD'); 
          }
   ?>
   <?php $url = $this->url(array('module'=>'advancedactivity','controller'=>'buy-sell','action' => 'create'), "default", true) ?>
  
   
   
<script type="text/javascript">
  var labels = new Object();
   <?php $form = new Advancedactivity_Form_BuySell_Create();
         foreach($form->getSubForm('fields')->getElements() as $el) :      ?>
            labels['fields-<?php echo $el->getName() ?>'] = '<?php echo $el->getLabel() ?>'; 
   <?php endforeach; ?>
   
  en4.core.runonce.add(function() {
    var type = 'wall';
    <?php if(Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitealbum') && Engine_Api::_()->advancedactivity()->checkVersion(Engine_Api::_()->getDbtable('modules', 'core')->getModule('sitealbum')->version, '4.8.5')): ?>
			var requestOptionsURL = en4.core.baseUrl + 'sitealbum/album/compose-upload/type/'+type; 
			var fancyUploadOptionsURL = en4.core.baseUrl + 'sitealbum/album/compose-upload/format/json/type/'+type;
    <?php else: ?>
			var requestOptionsURL = en4.core.baseUrl + 'album/album/compose-upload/type/'+type;
			var fancyUploadOptionsURL = en4.core.baseUrl + 'album/album/compose-upload/format/json/type/'+type;
    <?php endif; ?>
    if (composeInstance.options.type) type = composeInstance.options.type;
    composeInstance.addPlugin(new Composer.Plugin.Sell({
      title : '<?php echo $this->string()->escapeJavascript($this->translate('Sell Something')) ?>',
      lang : {
        'Sell Something' : '<?php echo $this->string()->escapeJavascript($this->translate('Sell Something')) ?>',
        'Select File' : '<?php echo $this->string()->escapeJavascript($this->translate('Select File')) ?>',
        'cancel' : '<?php echo $this->string()->escapeJavascript($this->translate('cancel')) ?>',
        'Loading...' : '<?php echo $this->string()->escapeJavascript($this->translate('Loading...')) ?>',
        'Continue' : '<?php echo $this->string()->escapeJavascript($this->translate('Continue')) ?>',
        'Unable to upload photo. Please click cancel and try again': '<?php echo $this->string()->escapeJavascript($this->translate('Unable to upload photo. Please click cancel and try again')) ?>'
      },
      requestOptions : {
        'url'  : requestOptionsURL,
        'sellURL': '<?php echo $url ?>',
        'currency': '<?php echo $currency ?>',
        'customLabels':labels
      },     
      fancyUploadOptions : {
        'url'  : fancyUploadOptionsURL,
        'limitFiles': <?php echo $attachMax ?>,
        'path' : en4.core.basePath + 'externals/fancyupload/Swiff.Uploader.swf',
      }
    }));
  });
</script>
<script type="text/javascript">
        function openCloseSell(element,sell_id){
            scriptJquery(element).removeClass();
            scriptJquery(element).addClass('aaf_buysell_waiting_image');
            url = en4.core.baseUrl + 'advancedactivity/buy-sell/open-close/sell_id/'+sell_id;
            var request = scriptJquery.ajax({
                'datatype': 'json',
                'url' : url,
                'method':'post',
                'data' : {
                'format' : 'json',
                'isAjax' : true,
                },
                'success':function(responseJSON){
                    responseJSON = JSON.parse(responseJSON);
                    if(responseJSON.closed){
                        scriptJquery(element).removeClass('aaf_feed_buysell_product_close');
                        scriptJquery(element).addClass('aaf_feed_buysell_product_open');
                        scriptJquery(element).html('<?php echo $this->translate("Mark As Open") ?>')
                    } else {
                        scriptJquery(element).addClass('aaf_feed_buysell_product_close');
                        scriptJquery(element).removeClass('aaf_feed_buysell_product_open');
                        scriptJquery(element).html('<?php echo $this->translate("Mark As Close") ?>')
                    }
                    scriptJquery(element).removeClass('aaf_buysell_waiting_image');
                }
            });
             
        }
</script>


