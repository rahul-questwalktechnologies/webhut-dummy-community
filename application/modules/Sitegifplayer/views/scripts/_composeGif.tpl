<?php
 /**
* SocialEngine
*
* @category   Application_Extensions
* @package    Advancedactivity
* @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
* @license    http://www.socialengineaddons.com/license/
* @version    $Id: _composeTag.tpl 6590 2012-26-01 00:00:00Z SocialEngineAddOns $
* @author     SocialEngineAddOns
*/
?>
<?php //if(empty ($this->isAFFWIDGET)) :  return;  endif; ?>
<?php $this->headScript()
     ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitegifplayer/externals/scripts/composer_gif.js') ?>
<?php $this->headScript()
     ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitegifplayer/externals/scripts/core.js') ?>
<?php $this->headScript()
     ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitegifplayer/externals/scripts/gifmooscroll/GIFMooVerticalScroll.js') ?>

<script type="text/javascript"> 
  en4.core.runonce.add(function() {
      var plugin = new Composer.Plugin.Gif({
       title: '<?php echo $this->translate("Add GIF") ?>',
       attachment: null,
       allowGiphySearch: '<?php echo $this->settings('sitegifplayer.giphy.apikey', '') && $this->settings('sitegifplayer.giphy.search', 1) ? 1: 0; ?>'
    });
    composeInstance.addPlugin(plugin);
  });
</script>
