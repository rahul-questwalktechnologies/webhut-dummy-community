<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestorelikebox
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: like-box.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>
<div class="layout_middle sitestore_create_wrapper">
	<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/edit_tabs.tpl' ; ?>
  <div class="sitestore_edit_content">
    <div class="sitestore_edit_header">
      <a href='<?php echo $this->url( array ( 'store_url' => Engine_Api::_()->sitestore()->getStoreUrl( $this->store_id ) ) , 'sitestore_entry_view' , true ) ?>'><?php echo $this->translate( 'VIEW_STORE' ) ; ?></a>
				<h3><?php echo $this->translate( 'Dashboard: ' ) . $this->sitestore->title ; ?></h3>
    </div>
    <div id="show_tab_content">
      <div class="sitestorelikebox_des">
				<h3><?php echo $this->translate('Configure a %s Store Badge' , Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'core.general.site.title' )) ?></h3>

        <p><?php echo $this->translate( 'Embeddable Store Badge enables you to concisely share and showcase your Store information and content on external blogs or websites. With this, you can gain visibility, popularity and Likes for your Store by attracting people. It enables people to:') ?>
				</p>
        <ul style="margin-left: 20px;">
					<?php //if(Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.faces' , 1 )): ?>
						<!--<li><?php //echo $this->translate( 'View that how many users already like this Store' ) ?></li>-->
					<?php //endif; ?>
						<li><?php echo $this->translate( 'See the information of this Store.' ) ?></li>
					<?php //if(Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.likebutton' , 1 )): ?>
						<li><?php echo $this->translate( 'See the recent content and updates of this Store for the various sections.' ) ?></li>
						<li><?php echo $this->translate( 'See how many people already like this Store.' ) ?></li>
						<li><?php echo $this->translate( 'Like this Store.' ) ?></li>
					<?php //endif; ?>
        </ul>
				<p><?php echo $this->translate( 'Below, you can customize the various aspects of your Store Badge. Copy the generated HTML and paste it into the source code for your web store.' ) ?></p>
      </div>

			<?php if ( empty($this->display) ): ?>
				<div class="tip">
					<span><?php echo $this->translate('You have chosen a restricted View Privacy for your Store. To be able to promote your Store via embeddable badges, please change the View Privacy to Everyone from %1shere%2s.', '<a href='.$this->url(array('store_id' => $this->store_id), 'sitestore_edit', true) . '>','<a>'); ?></span>
				</div>
			<?php else: ?>
      <div class="sitestorestore_likebox_create">
        <?php echo $this->form->render( $this ) ; ?>
      </div>
      <div class='sitestorestore_layout_right'>
        <div id="like_box_content"> 
          <iframe scrolling="no" frameborder="0" id="like_box_iframe" src="" style="overflow: auto; width: 300px; height: 800;" allowTransparency="true" ></iframe>
        </div>
			<?php endif; ?>
      </div>
    </div>
  </div>
</div>
<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() {
    setLikeBox();
  });

  function setLikeBox(){

    var lodingImage='<center><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loader.gif" alt="Loading..."  /></center>' ;
    document.getElementById('like_box_iframe').contentWindow.document.body.innerHTML=lodingImage;
		var likebox_type = "<?php echo $this->likebox_type ?>";
		var width;
		var height;

    if (scriptJquery("#widht").length)	{ var width=escape(scriptJquery("#widht").val()); }
    if (scriptJquery("#height").length)	{ var height=escape(scriptJquery("#height").val()); }
    if (scriptJquery("#titleturncation").length)	{var titleturncation=escape(scriptJquery("#titleturncation").val()); }
    if (scriptJquery("#border_color").length)	{var border_color=escape(scriptJquery("#border_color").val()); }
    if (scriptJquery("#colorscheme").length)	{ var colorscheme=scriptJquery("#colorscheme").val(); }
    if (scriptJquery("#faces").length)	{	var faces=scriptJquery("#faces").prop('checked'); }
    if (scriptJquery("#stream").length)	{ var stream=scriptJquery("#stream").prop('checked'); }
    if (scriptJquery("#streamupdatefeed").length)	{ var streamupdatefeed= scriptJquery("#streamupdatefeed").prop('checked'); 	}
    if (scriptJquery("#streaminfo").length)	{ var streaminfo= scriptJquery("#streaminfo").prop('checked'); 	}
    if (scriptJquery("#streammap").length)	{ var streammap= scriptJquery("#streammap").prop('checked'); 	}
    if (scriptJquery("#streamreview").length){var streamreview= scriptJquery("#streamreview").prop('checked');	}
    if (scriptJquery("#streamdiscussion").length)	{ var streamdiscussion= scriptJquery("#streamdiscussion").prop('checked'); 	}
    if (scriptJquery("#streamalbum").length)	{ var streamalbum= scriptJquery("#streamalbum").prop('checked'); 	}
    if (scriptJquery("#streamevent").length)	{ var streamevent= scriptJquery("#streamevent").prop('checked');	 }
    if (scriptJquery("#streampoll").length)	{	var streampoll= scriptJquery("#streampoll").prop('checked');	}
    if (scriptJquery("#streamnote").length)	{ var streamnote= scriptJquery("#streamnote").prop('checked');	}
    if (scriptJquery("#streamoffer").length)	{	var streamoffer= scriptJquery("#streamoffer").prop('checked');	}
    if (scriptJquery("#streamvideo").length)	{	var streamvideo= scriptJquery("#streamvideo").prop('checked');	}
    if (scriptJquery("#streammusic").length){var streammusic= scriptJquery("#streammusic").prop('checked');	}
    if (scriptJquery("#streamdocument").length){	var streamdocument= scriptJquery("#streamdocument").prop('checked'); }
    if (scriptJquery("#header").length)	{ var header = scriptJquery("#header").prop('checked');		 }

    var srcUrl = '';
    var store_id = '<?php echo $this->store_id; ?>';
		if (height<=0 || height==null ) {
			height = '<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.default.hight'); ?>';
		}

		if (width<=0 || width==null ) {
			width = '<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.default.width'); ?>';
		}

		if( likebox_type == 1 ) {
			srcUrl="<?php echo $this->url( array ( 'action' => 'index' ) , 'sitestorelikebox_general' , true ) ?>?store_id="+store_id+"&width="+width+"&height="+height+"&titleturncation="+titleturncation+"&border_color="+border_color+"&colorscheme="+colorscheme+"&faces="+faces+"&stream="+stream+"&streamupdatefeed="+streamupdatefeed+"&streaminfo="+streaminfo+"&streammap="+streammap+"&streamreview="+streamreview+"&streamalbum="+streamalbum+"&streamdiscussion="+streamdiscussion+"&streamevent="+streamevent+"&streampoll="+streampoll+"&streamnote="+streamnote+"&streamoffer="+streamoffer+"&streamvideo="+streamvideo+"&streamdocument="+streamdocument+"&streammusic="+streammusic+"&header="+header+"&edit="+1;
		}

		document.getElementById('like_box_iframe').style.height=height+"px";
		document.getElementById('like_box_iframe').style.width=width+"px";
		document.getElementById('like_box_iframe').src=srcUrl;
  }

  function getCode()	{

		var likebox_type = "<?php echo $this->likebox_type ?>";
		var width;
		var height;

		var srcUrl = '';
                var store_id = '<?php echo $this->store_id; ?>';
		if( likebox_type == 1 ) {

			srcUrl="<?php echo $this->url( array ( 'action' => 'get-like-code' ) , 'sitestorelikebox_general' , true ) ?>?store_id="+store_id;

			if (scriptJquery("#widht").length)	{
				var width=escape(scriptJquery("#widht").val());

				if (width<=0 || width==null ) {
					width = '<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.default.width'); ?>';
				}
				srcUrl += "&width="+width;
			}	else	{
				var width = '<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.default.width'); ?>';
					srcUrl += "&width="+width;
			}

			if (scriptJquery("#height").length)	{
				var height=escape(scriptJquery("#height").val());
					if (height<=0 || height==null ) {
						height = '<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.default.hight'); ?>';
					}
					srcUrl += "&height="+height;
			}	else {
				var height = '<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.default.hight'); ?>';
					srcUrl += "&height="+height;
			}

			if (scriptJquery("#titleturncation").length)	{
				var titleturncation=escape(scriptJquery("#titleturncation").val());
				srcUrl += "&titleturncation="+titleturncation;
			}

			if (scriptJquery("#border_color").length) {
				var border_color=escape(scriptJquery("#border_color").val());
				srcUrl += "&border_color="+border_color;
			}

			if (scriptJquery("#colorscheme").length)	{
				var colorscheme=scriptJquery("#colorscheme").val();
				srcUrl += "&colorscheme="+colorscheme;
			}

			if (scriptJquery("#faces").length)	{
			var faces=scriptJquery("#faces").attr("checked");
			srcUrl += "&faces="+faces;
			}
			if (scriptJquery("#header").length)	{
				var header = scriptJquery("#header").attr("checked");
				srcUrl += "&header="+header;
			}

			if (scriptJquery("#stream").length)	{
				var stream=scriptJquery("#stream").attr("checked");
				srcUrl += "&stream="+stream;
			}
			if (scriptJquery("#streamupdatefeed").length)	{
				var streamupdatefeed= scriptJquery("#streamupdatefeed").attr("checked");
				srcUrl += "&streamupdatefeed="+streamupdatefeed;
			}
			if (scriptJquery("#streaminfo").length)	{
				var streaminfo= scriptJquery("#streaminfo").attr("checked");
				srcUrl += "&streaminfo="+streaminfo;
			}
			if (scriptJquery("#streammap").length)	{
				var streammap= scriptJquery("#streammap").attr("checked");
				srcUrl += "&streammap="+streammap;
			}
			if (scriptJquery("#streamreview").length) {
				var streamreview= scriptJquery("#streamreview").attr("checked");
				srcUrl += "&streamreview="+streamreview;
			}
			if (scriptJquery("#streamdiscussion").length)	{
				var streamdiscussion= scriptJquery("#streamdiscussion").attr("checked");
				srcUrl += "&streamdiscussion="+streamdiscussion;
			}
			if (scriptJquery("#streamalbum").length)	{
			var streamalbum= scriptJquery("#streamalbum").attr("checked");
			srcUrl += "&streamalbum="+streamalbum;
			}
			if (scriptJquery("#streamevent").length)	{
				var streamevent= scriptJquery("#streamevent").attr("checked");
				srcUrl += "&streamevent="+streamevent;
			}
			if (scriptJquery("#streampoll").length)	{
			var streampoll= scriptJquery("#streampoll").attr("checked");
			srcUrl += "&streampoll="+streampoll;
			}
			if (scriptJquery("#streamnote").length)	{
				var streamnote= scriptJquery("#streamnote").attr("checked");
				srcUrl += "&streamnote="+streamnote;
			}

			if (scriptJquery("#streamoffer").length)	{
				var streamoffer= scriptJquery("#streamoffer").attr("checked");
				srcUrl +="&streamoffer="+streamoffer;
			}
			if (scriptJquery("#streamvideo").length)	{
				var streamvideo= scriptJquery("#streamvideo").attr("checked");
				srcUrl += "&streamvideo="+streamvideo;
			}
			if (scriptJquery("#streammusic").length){
				var streammusic= scriptJquery("#streammusic").attr("checked");
				srcUrl += "&streammusic="+streammusic;
			}

			if (scriptJquery("#streamdocument").length){
				var streamdocument= scriptJquery("#streamdocument").attr("checked");
				srcUrl += "&streamdocument="+streamdocument;
			} 
			Smoothbox.open(srcUrl);
		}
  }
</script>

<script type="text/javascript">

function showOptions(option) {

	if(scriptJquery('#stream-wrapper').length) {

		if(scriptJquery('#stream').attr("checked")) {

			if(scriptJquery('#streamupdatefeed-wrapper').length) {	scriptJquery('#streamupdatefeed-wrapper').css( 'display', 'block' );	}
			if(scriptJquery('#streaminfo-wrapper').length) {	scriptJquery('#streaminfo-wrapper').css( 'display', 'block' );	}
			if(scriptJquery('#streammap-wrapper').length) {	scriptJquery('#streammap-wrapper').css( 'display', 'block' );	}
      if(scriptJquery('#streamnote-wrapper').length) {	scriptJquery('#streamnote-wrapper').css( 'display', 'block' );	 }
      if(scriptJquery('#streamvideo-wrapper').length) {	scriptJquery('#streamvideo-wrapper').css( 'display', 'block' );	}
			if(scriptJquery('#streampoll-wrapper').length) {	scriptJquery('#streampoll-wrapper').css( 'display', 'block' );	}
			if(scriptJquery('#streamdocument-wrapper').length) {	scriptJquery('#streamdocument-wrapper').css( 'display', 'block' );	}
			if(scriptJquery('#streamdiscussion-wrapper').length) {	scriptJquery('#streamdiscussion-wrapper').css( 'display', 'block' );	}
			if(scriptJquery('#streammusic-wrapper').length) {	scriptJquery('#streammusic-wrapper').css( 'display', 'block' );	}
			if(scriptJquery('#streamreview-wrapper').length) {	scriptJquery('#streamreview-wrapper').css( 'display', 'block' );	}

			if(scriptJquery('#streamevent-wrapper').length) {	scriptJquery('#streamevent-wrapper').css( 'display', 'block' );	}
			if(scriptJquery('#streamalbum-wrapper').length) { scriptJquery('#streamalbum-wrapper').css( 'display', 'block' );	}
			if(scriptJquery('#streamoffer-wrapper').length) {	scriptJquery('#streamoffer-wrapper').css( 'display', 'block' );	}
		}
		else {
			if(scriptJquery('#streamupdatefeed-wrapper').length) {	scriptJquery('#streamupdatefeed-wrapper').css( 'display', 'none' );	}
			if(scriptJquery('#streaminfo-wrapper').length) {	scriptJquery('#streaminfo-wrapper').css( 'display', 'none' );	}
			if(scriptJquery('#streammap-wrapper').length) {	scriptJquery('#streammap-wrapper').css( 'display', 'none' );	}
      if(scriptJquery('#streamnote-wrapper').length) {	scriptJquery('#streamnote-wrapper').css( 'display', 'none' );	 }
      if(scriptJquery('#streamvideo-wrapper').length) {	scriptJquery('#streamvideo-wrapper').css( 'display', 'none' );	}
			if(scriptJquery('#streampoll-wrapper').length) {	scriptJquery('#streampoll-wrapper').css( 'display', 'none' );	}
			if(scriptJquery('#streamdocument-wrapper').length) {	scriptJquery('#streamdocument-wrapper').css( 'display', 'none' );	}
			if(scriptJquery('#streamdiscussion-wrapper').length) {	scriptJquery('#streamdiscussion-wrapper').css( 'display', 'none' );	}
			if(scriptJquery('#streammusic-wrapper').length) {	scriptJquery('#streammusic-wrapper').css( 'display', 'none' );	}
			if(scriptJquery('#streamreview-wrapper').length) {	scriptJquery('#streamreview-wrapper').css( 'display', 'none' );	}
			if(scriptJquery('#streamevent-wrapper').length) {	scriptJquery('#streamevent-wrapper').css( 'display', 'none' );	}
			if(scriptJquery('#streamalbum-wrapper').length) { scriptJquery('#streamalbum-wrapper').css( 'display', 'none' );	}
			if(scriptJquery('#streamoffer-wrapper').length) {	scriptJquery('#streamoffer-wrapper').css( 'display', 'none' );	}
		}
	}
  setLikeBox();
}
</script>
