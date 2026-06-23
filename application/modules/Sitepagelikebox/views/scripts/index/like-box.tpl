<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagelikebox
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: like-box.tpl 2011-10-10 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>
<div class="layout_middle sitepage_create_wrapper">
	<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/edit_tabs.tpl' ; ?>
  <div class="sitepage_edit_content">
    <div class="sitepage_edit_header">
      <a href='<?php echo $this->url( array ( 'page_url' => Engine_Api::_()->sitepage()->getPageUrl( $this->page_id ) ) , 'sitepage_entry_view' , true ) ?>'><?php echo $this->translate( 'View Page' ) ; ?></a>
				<h3><?php echo $this->translate( 'Dashboard: ' ) . $this->sitepage->title ; ?></h3>
    </div>
    <div id="show_tab_content">
      <div class="sitepagelikebox_des">
				<h3><?php echo $this->translate('Configure a %s Page Badge' , Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'core.general.site.title' )) ?></h3>

        <p><?php echo $this->translate( 'Embeddable Page Badge enables you to concisely share and showcase your Page information and content on external blogs or websites. With this, you can gain visibility, popularity and Likes for your Page by attracting people. It enables people to:') ?>
				</p>
        <ul style="margin-left: 20px;">
					<?php //if(Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.faces' , 1 )): ?>
						<!--<li><?php //echo $this->translate( 'View that how many users already like this Page' ) ?></li>-->
					<?php //endif; ?>
						<li><?php echo $this->translate( 'See the information of this Page.' ) ?></li>
					<?php //if(Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.likebutton' , 1 )): ?>
						<li><?php echo $this->translate( 'See the recent content and updates of this Page for the various sections.' ) ?></li>
						<li><?php echo $this->translate( 'See how many people already like this Page.' ) ?></li>
						<li><?php echo $this->translate( 'Like this Page.' ) ?></li>
					<?php //endif; ?>
        </ul>
				<p><?php echo $this->translate( 'Below, you can customize the various aspects of your Page Badge. Copy the generated HTML and paste it into the source code for your web page.' ) ?></p>
      </div>

			<?php if ( empty($this->display) ): ?>
				<div class="tip">
					<span><?php echo $this->translate('You have chosen a restricted View Privacy for your Page. To be able to promote your Page via embeddable badges, please change the View Privacy to Everyone from <a href="'.$this->url(array('page_id' => $this->page_id), 'sitepage_edit', true) . '">here<a>.'); ?></span>
				</div>
			<?php else: ?>
      <div class="sitepagepage_likebox_create">
        <?php echo $this->form->render( $this ) ; ?>
      </div>
      <div class='sitepagepage_layout_right'>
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

    var lodingImage='<center><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/loader.gif" alt="Loading..."  /></center>' ;
    document.getElementById('like_box_iframe').contentWindow.document.body.innerHTML=lodingImage;
		var likebox_type = "<?php echo $this->likebox_type ?>";
		var width;
		var height;

    if (scriptJquery("#widht").length)	{ var width=escape(scriptJquery("#widht").val()); }
    if (scriptJquery("#height").length)	{ var height=escape(scriptJquery("#height").val()); }
    if (scriptJquery("#titleturncation").length)	{var titleturncation=escape(scriptJquery("#titleturncation").val()); }
    if (scriptJquery("#border_color").length)	{var border_color=escape(scriptJquery("#border_color").val()); }
    if (scriptJquery("#colorscheme").length)	{ var colorscheme=scriptJquery("#colorscheme").val(); }
    if (scriptJquery("#faces").length)	{	var faces=scriptJquery("#faces").is(':checked'); }
    if (scriptJquery("#stream").length)	{ var stream=scriptJquery("#stream").is(':checked'); }
    if (scriptJquery("#streamupdatefeed").length)	{ var streamupdatefeed= scriptJquery("#streamupdatefeed").is(':checked'); 	}
    if (scriptJquery("#streaminfo").length)	{ var streaminfo= scriptJquery("#streaminfo").is(':checked'); 	}
    if (scriptJquery("#streammap").length)	{ var streammap= scriptJquery("#streammap").is(':checked'); 	}
    if (scriptJquery("#streamreview").length){var streamreview= scriptJquery("#streamreview").is(':checked');	}
    if (scriptJquery("#streamdiscussion").length)	{ var streamdiscussion= scriptJquery("#streamdiscussion").is(':checked'); 	}
    if (scriptJquery("#streamalbum").length)	{ var streamalbum= scriptJquery("#streamalbum").is(':checked'); 	}
    if (scriptJquery("#streamevent").length)	{ var streamevent= scriptJquery("#streamevent").is(':checked');	 }
    if (scriptJquery("#streampoll").length)	{	var streampoll= scriptJquery("#streampoll").is(':checked');	}
    if (scriptJquery("#streamnote").length)	{ var streamnote= scriptJquery("#streamnote").is(':checked');	}
    if (scriptJquery("#streamoffer").length)	{	var streamoffer= scriptJquery("#streamoffer").is(':checked');	}
    if (scriptJquery("#streamvideo").length)	{	var streamvideo= scriptJquery("#streamvideo").is(':checked');	}
    if (scriptJquery("#streammusic").length){var streammusic= scriptJquery("#streammusic").is(':checked');	}
    if (scriptJquery("#streamdocument").length){	var streamdocument= scriptJquery("#streamdocument").is(':checked'); }
    if (scriptJquery("#header").length)	{ var header = scriptJquery("#header").is(':checked');		 }
    var tempsrcUrl = '';  
    <?php foreach ($this->multiOptions as $key => $option): ?>
            if (scriptJquery("#<?php echo $option?>")) {
            var <?php echo $option?> = (scriptJquery("#<?php echo $option?>").is(':checked'));
            tempsrcUrl = tempsrcUrl + "&<?php echo $option?>="+<?php echo $option?>;
        }
        <?php endforeach; ?>
    var srcUrl = '';
    var page_id = '<?php echo $this->page_id; ?>';
		if (height<=0 || height==null ) {
			height = '<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.default.hight'); ?>';
		}

		if (width<=0 || width==null ) {
			width = '<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.default.width'); ?>';
		}

		if( likebox_type == 1 ) {
			srcUrl="<?php echo $this->url( array ( 'action' => 'index' ) , 'sitepagelikebox_general' , true ) ?>?page_id="+page_id+"&width="+width+"&height="+height+"&titleturncation="+titleturncation+"&border_color="+border_color+"&colorscheme="+colorscheme+"&faces="+faces+"&stream="+stream+"&streamupdatefeed="+streamupdatefeed+"&streaminfo="+streaminfo+"&streammap="+streammap+"&streamreview="+streamreview+"&streamalbum="+streamalbum+"&streamdiscussion="+streamdiscussion+"&streamevent="+streamevent+"&streampoll="+streampoll+"&streamnote="+streamnote+"&streamoffer="+streamoffer+"&streamvideo="+streamvideo+"&streamdocument="+streamdocument+"&streammusic="+streammusic+ tempsrcUrl +"&header="+header+"&edit="+1;
		}

		document.getElementById('like_box_iframe').style.height=height+"px";
		document.getElementById('like_box_iframe').style.width=width+"px";
		document.getElementById('like_box_iframe').src=srcUrl;
  }

  function getCode()	{

		var likebox_type = "<?php echo $this->likebox_type ?>";
		var width;
		var height;


                 var tempsrcUrl = '';  
                <?php foreach ($this->multiOptions as $key => $option): ?>
                        if (scriptJquery("#<?php echo $option?>")) {
                        var <?php echo $option?> = (scriptJquery("#<?php echo $option?>").is(':checked'));
                        tempsrcUrl = tempsrcUrl + "&<?php echo $option?>="+<?php echo $option?>;
                    }
                    <?php endforeach; ?>
		var srcUrl = '';
                var page_id = '<?php echo $this->page_id; ?>';
		if( likebox_type == 1 ) {

			srcUrl="<?php echo $this->url( array ( 'action' => 'get-like-code' ) , 'sitepagelikebox_general' , true ) ?>?page_id="+page_id;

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
			var faces=scriptJquery("#faces").is(':checked');
			srcUrl += "&faces="+faces;
			}
			if (scriptJquery("#header").length)	{
				var header = scriptJquery("#header").is(':checked');
				srcUrl += "&header="+header;
			}

			if (scriptJquery("#stream").length)	{
				var stream=scriptJquery("#stream").is(':checked');
				srcUrl += "&stream="+stream;
			}
			if (scriptJquery("#streamupdatefeed").length)	{
				var streamupdatefeed= scriptJquery("#streamupdatefeed").is(':checked');
				srcUrl += "&streamupdatefeed="+streamupdatefeed;
			}
			if (scriptJquery("#streaminfo").length)	{
				var streaminfo= scriptJquery("#streaminfo").is(':checked');
				srcUrl += "&streaminfo="+streaminfo;
			}
			if (scriptJquery("#streammap").length)	{
				var streammap= scriptJquery("#streammap").is(':checked');
				srcUrl += "&streammap="+streammap;
			}
			if (scriptJquery("#streamreview").length) {
				var streamreview= scriptJquery("#streamreview").is(':checked');
				srcUrl += "&streamreview="+streamreview;
			}
			if (scriptJquery("#streamdiscussion").length)	{
				var streamdiscussion= scriptJquery("#streamdiscussion").is(':checked');
				srcUrl += "&streamdiscussion="+streamdiscussion;
			}
			if (scriptJquery("#streamalbum").length)	{
			var streamalbum= scriptJquery("#streamalbum").is(':checked');
			srcUrl += "&streamalbum="+streamalbum;
			}
			if (scriptJquery("#streamevent").length)	{
				var streamevent= scriptJquery("#streamevent").is(':checked');
				srcUrl += "&streamevent="+streamevent;
			}
			if (scriptJquery("#streampoll").length)	{
			var streampoll= scriptJquery("#streampoll").is(':checked');
			srcUrl += "&streampoll="+streampoll;
			}
			if (scriptJquery("#streamnote").length)	{
				var streamnote= scriptJquery("#streamnote").is(':checked');
				srcUrl += "&streamnote="+streamnote;
			}

			if (scriptJquery("#streamoffer").length)	{
				var streamoffer= scriptJquery("#streamoffer").is(':checked');
				srcUrl +="&streamoffer="+streamoffer;
			}
			if (scriptJquery("#streamvideo").length)	{
				var streamvideo= scriptJquery("#streamvideo").is(':checked');
				srcUrl += "&streamvideo="+streamvideo;
			}
			if (scriptJquery("#streammusic").length){
				var streammusic= scriptJquery("#streammusic").is(':checked');
				srcUrl += "&streammusic="+streammusic;
			}

			if (scriptJquery("#streamdocument").length){
				var streamdocument= scriptJquery("#streamdocument").is(':checked');
				srcUrl += "&streamdocument="+streamdocument;
			} 
                        
                        srcUrl += tempsrcUrl;
			Smoothbox.open(srcUrl);
		}
  }
</script>

<script type="text/javascript">

function showOptions(option) {

	if(scriptJquery('#stream-wrapper').length) {

		if(scriptJquery('#stream').is(':checked')) {

			if(scriptJquery('#streamupdatefeed-wrapper')) {	scriptJquery('#streamupdatefeed-wrapper').css('display','block');	}
			if(scriptJquery('#streaminfo-wrapper')) {	scriptJquery('#streaminfo-wrapper').css('display','block');	}
			if(scriptJquery('#streammap-wrapper')) {	scriptJquery('#streammap-wrapper').css('display','block');	}
      if(scriptJquery('#streamnote-wrapper')) {	scriptJquery('#streamnote-wrapper').css('display','block');	 }
      if(scriptJquery('#streamvideo-wrapper')) {	scriptJquery('#streamvideo-wrapper').css('display','block');	}
			if(scriptJquery('#streampoll-wrapper')) {	scriptJquery('#streampoll-wrapper').css('display','block');	}
			if(scriptJquery('#streamdocument-wrapper')) {	scriptJquery('#streamdocument-wrapper').css('display','block');	}
			if(scriptJquery('#streamdiscussion-wrapper')) {	scriptJquery('#streamdiscussion-wrapper').css('display','block');	}
			if(scriptJquery('#streammusic-wrapper')) {	scriptJquery('#streammusic-wrapper').css('display','block');	}
			if(scriptJquery('#streamreview-wrapper')) {	scriptJquery('#streamreview-wrapper').css('display','block');	}

			if(scriptJquery('#streamevent-wrapper')) {	scriptJquery('#streamevent-wrapper').css('display','block');	}
			if(scriptJquery('#streamalbum-wrapper')) { scriptJquery('#streamalbum-wrapper').css('display','block');	}
			if(scriptJquery('#streamoffer-wrapper')) {	scriptJquery('#streamoffer-wrapper').css('display','block');	}
		}
		else {
			if(scriptJquery('#streamupdatefeed-wrapper')) {	scriptJquery('#streamupdatefeed-wrapper').css('display','none')	}
			if(scriptJquery('#streaminfo-wrapper')) {	scriptJquery('#streaminfo-wrapper').css('display','none')	}
			if(scriptJquery('#streammap-wrapper')) {	scriptJquery('#streammap-wrapper').css('display','none')	}
      if(scriptJquery('#streamnote-wrapper')) {	scriptJquery('#streamnote-wrapper').css('display','none')	 }
      if(scriptJquery('#streamvideo-wrapper')) {	scriptJquery('#streamvideo-wrapper').css('display','none')	}
			if(scriptJquery('#streampoll-wrapper')) {	scriptJquery('#streampoll-wrapper').css('display','none')	}
			if(scriptJquery('#streamdocument-wrapper')) {	scriptJquery('#streamdocument-wrapper').css('display','none')	}
			if(scriptJquery('#streamdiscussion-wrapper')) {	scriptJquery('#streamdiscussion-wrapper').css('display','none')	}
			if(scriptJquery('#streammusic-wrapper')) {	scriptJquery('#streammusic-wrapper').css('display','none')	}
			if(scriptJquery('#streamreview-wrapper')) {	scriptJquery('#streamreview-wrapper').css('display','none')	}
			if(scriptJquery('#streamevent-wrapper')) {	scriptJquery('#streamevent-wrapper').css('display','none')	}
			if(scriptJquery('#streamalbum-wrapper')) { scriptJquery('#streamalbum-wrapper').css('display','none')	}
			if(scriptJquery('#streamoffer-wrapper')) {	scriptJquery('#streamoffer-wrapper').css('display','none')	}
		}
	}
  setLikeBox();
}
</script>
