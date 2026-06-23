<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteusercoverphoto
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: upload-cover-photo.tpl 6590 2013-06-03 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
  <div id="loading_content">
    <div class="seaocore_content_loader"></div>
  </div>
  <script type="text/javascript">
    parent.parent.window.location.href = '<?php echo $this->user->getHref();?>';
  </script>
