<?php ?>
<style type="text/css">
.form-sub-heading{
	margin-top:10px;
	border-top: 1px solid #EEEEEE;

	height: 1em;
	margin-bottom: 15px;
}
.form-sub-heading div{
	display: block;
	overflow: hidden;
	padding: 4px 6px 4px 0px;
	font-weight: bold;
	float:left;
	margin-top:10px;

}
</style>

<div class="form-sub-heading">
	<div><?php echo $this->translate("Google Contact Importer Setting");?></div>
	<div><a href="<?php echo $this->url(array('module' => 'seaocore', 'controller' => 'admin-settings', 'action' => 'help-invite'), 'default', true); ?>" ><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Suggestion/externals/images/admin/help.gif"></a></div>
</div>

<div id="google_apikey-wrapper" class="form-wrapper" style="border-bottom: 1px solid #EEEEEE;">
  <div id="google_apikey-label" class="form-label">
    <label for="google_apikey" ><?php echo $this->translate("Client ID");?></label>
  </div>
  <div id="google_apikey-element" class="form-element">
    <input name="google_apikey" id="google_apikey" value="<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('google.apikey'); ?>" type="text">
  </div>
</div>

