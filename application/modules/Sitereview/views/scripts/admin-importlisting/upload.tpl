<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: upload.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<div class="settings">
<?php if($this->error): ?>
<div style="color: red;"><?php echo $this->error ?></div>
<?php endif; ?>

<div id="uploader-container" class="uploader admin_files_uploader" >
  <div id="demo-fallback">
    <form action="<?php echo $this->url(array('action' => 'upload')) ?>" method="post" id="form-upload" enctype="multipart/form-data">
      <label for="Filedata" >Select File</label>
      <input type="file" id="Filedata" name="Filedata" />
      <br />
      <br />
      
      <input type="hidden" name="ul" value="1" />
      <input type="hidden" name="ut" value="standard" />
      <button type="submit"><?php echo $this->translate('Upload') ?></button>
      <button type="button" onclick="parent.Smoothbox.close()"><?php echo $this->translate('Cancel') ?></button>
    </form>
  </div>
</div>
</div>