<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitereview/externals/styles/style_sitereview.css');
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitereview/externals/styles/style_sitereview_dashboard.css');
?>

<script type='text/javascript'>
  function toggles(switchElement) { 
    if (switchElement.value == '1'){
      document.getElementById('upload').style.display = 'none';
      document.getElementById('search').style.display = 'block';
    }
    else {
      document.getElementById('upload').style.display = 'block';
      document.getElementById('search').style.display = 'none';    
		}       
  }
</script>

<?php if ($this->canEdit): ?>
  <?php include_once APPLICATION_PATH . '/application/modules/Sitereview/views/scripts/_DashboardNavigation.tpl'; ?>
  <div class="sr_dashboard_content">
  <?php else: ?>
		<div class="sr_view_top">
		<?php echo $this->htmlLink($this->sitereview->getHref(array('profile_link' => 1)), $this->itemPhoto($this->sitereview, 'thumb.icon', '', array('align' => 'left'))) ?>
		<h2>	
			<?php echo $this->sitereview->__toString() ?>	
			<?php echo $this->translate('&raquo; '); ?>
			<?php echo $this->htmlLink($this->sitereview->getHref(array('tab'=>$this->content_id)), $this->translate('Videos')) ?>
		</h2>
	</div>
<?php endif; ?>

	<div id="box">
		<h3><?php echo $this->translate("%s Videos", $this->listing_singular_uc); ?></h3>
		<div class="sr_video_add_options" >
			<p><?php echo $this->translate('You may add a video to your listing either by choosing from your existing videos, or by posting a new video:') ?></p>
			<div>
				<?php if(  $this->display==0):?>
				<input type="radio"  name="video" value="1"  onClick="toggles(this);"  checked/><?php echo $this->translate('Choose from your existing videos') ?>
				<?php else: ?>
				<input type="radio"  name="video" value="1"  onClick="toggles(this);"  /> <?php echo $this->translate('Search your video') ?>
				<?php endif; ?>
			</div>	
			<div>
				<?php if(  $this->display==0):?>
					<input type="radio"  name="video" value="0"  onClick="toggles(this);" /> <?php echo $this->translate('Post New Video') ?>   
				<?php else: ?>
					<input type="radio"  name="video" value="0"  onClick="toggles(this);" checked /> <?php echo $this->translate('Upload New video') ?>
				<?php endif; ?>
			</div>
		</div>
		<div class="sr_video_add_source">
			<div id='search'>
				<form id='video_selected' method='post' action='<?php echo $this->url(array('action' => 'load', 'content_id' => $this->content_id, 'listing_id' => $this->listing_id), "sitereview_video_upload_listtype_$this->listingtype_id") ?>' class="global_form">
					<div>
						<div>
							<?php if (!empty($this->message)): ?>
								<div class="tip"> 
									<span>
										<?php echo $this->message; ?>
									</span>
								</div>
							<?php  endif;?>
						<h3> <?php echo $this->translate('Choose your Video') ?></h3>
						<div class="form-elements">
							<div class="form-wrapper">
								<div class="form-label">
									<label class="optional"><?php echo $this->translate('Enter Title') ?></label>
								</div>
								<div class="form-element">
									<input type="text" id="searchtext" name="searchtext" value=""/>
								<p class="description"><?php echo $this->translate('Search and select from your videos using this auto-suggest field.') ?></p>
								</div>
							</div>
							<div class="form-wrapper" style="display: block;">
								<div class="form-label">&nbsp;</div>
								<div class="form-element">
									<input type="hidden" id="video_id" name="video_id" />
									<button type="submit" name="submit" class="mtop10"><?php echo $this->translate('Continue &raquo;') ?></button>
								</div>
							</div>
						</div>
					</div>
				</div>    
			</form>
		</div>
	</div>
</div>   
 
	<div id='upload' style="display: none;" >
			<?php if (($this->current_count >= $this->quota) && !empty($this->quota)): ?>
			<div class="tip">
				<span>
          <?php $url = $this->url(array('action' => 'manage'), 'video_general');?>
					<?php echo $this->translate('You have already uploaded the maximum number of videos allowed.'); ?>
					<?php echo $this->translate('If you would like to upload a new video, please %1$s an old one first.', "<a href='$url'>delete</a>"); ?>
				</span>
			</div>
		<?php else: ?>
			<?php echo $this->form->render($this); ?>
		<?php endif; ?>
	</div>
<?php if($this->canEdit): ?>
	</div>
</div>
<?php endif; ?>

<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function() {
		<?php if(  $this->display==1):?>
      document.getElementById('upload').style.display = 'block';
      document.getElementById('search').style.display = 'none'; 
    <?php endif;?>
        
		<?php if(empty(  $this->videoCount)):?>
      document.getElementById('upload').style.display = 'block';
      document.getElementById('box').style.display = 'none';
      document.getElementById('search').style.display = 'none';
    <?php endif;?>
	});
</script>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
	en4.core.runonce.add(function()
	{

		var contentAutocomplete =scriptJquery('#searchtext').selectize({
      maxItems: 1,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      render: {
        option: function(token, escape) {
         	var content = '';
           content = content + `
           <li class="selectize-search" >
           ${token.photo}
           <div>
           ${token.label}
           </div>
           <input type="hidden" value="${token}"/>
           </li>
            `;
        	return content;
        }
     },
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'sitereview', 'controller' => 'video', 'action' => 'suggest','listingtype_id' => $this->listingtype_id), 'default', true) ?>',
          data: { text: query },
          success: function (token) {
            callback(token);
          },
          error: function () {
            callback([]);
          }
        });
      }
    });

		// contentAutocomplete.on('onSelection', function(element, selected, value, input) {
		// 	scriptJquery('#video_id').value = selected.retrieve('autocompleteChoice').id;

		// });
	});

	var current_code;

	var ignoreValidation = function(){
		scriptJquery('#upload-wrapper').css( 'display', "block" );
		scriptJquery('#validation').css( 'display', "none" );
		scriptJquery('#code').val(current_code);
		scriptJquery('#ignore').val(true);
	}

	var updateTextFields = function()
	{
		var video_element = document.getElementById("type");
		var url_element = document.getElementById("url-wrapper");
		var file_element = document.getElementById("file-wrapper");
		var submit_element = document.getElementById("upload-wrapper");

		scriptJquery('#upload-wrapper').css( 'display', "none" );

		// If video source is empty
		if (video_element.value == 0)
		{
			scriptJquery('#url').val('');
			file_element.style.display = "none";
			url_element.style.display = "none";
			return;
		}

		if (scriptJquery('#code').length && scriptJquery('#url').length)
		{
			scriptJquery('#type-wrapper').css( 'display', "none" );
			file_element.style.display = "none";
			scriptJquery('#upload-wrapper').css( 'display', "block" );
			return;
		}

		// If video source is youtube or vimeo
		if (video_element.value == 1 || video_element.value == 2)
		{
			scriptJquery('#url').val('');
			scriptJquery('#code').val('');
			file_element.style.display = "none";
			url_element.style.display = "block";
			return;
		}

		// If video source is from computer
		if (video_element.value == 3)
		{
			scriptJquery('#url').val('');
			scriptJquery('#code').val('');
			file_element.style.display = "block";
			url_element.style.display = "none";
			return;
		}

		// if there is video_id that means this form is returned from uploading because some other required field
		if (scriptJquery('#id').length)
		{
			scriptJquery('#type-wrapper').css( 'display', "none" );
			file_element.style.display = "none";
			scriptJquery('#upload-wrapper').css( 'display', "block" );
			return;
		}
	}

	var video = {
    active : false,

    debug : false,

    currentUrl : null,

    currentTitle : null,

    currentDescription : null,

    currentImage : 0,

    currentImageSrc : null,

    imagesLoading : 0,

    images : [],

    maxAspect : (10 / 3), //(5 / 2), //3.1,

    minAspect : (3 / 10), //(2 / 5), //(1 / 3.1),

    minSize : 50,

    maxPixels : 500000,

    monitorInterval: null,

    monitorLastActivity : false,

    monitorDelay : 500,

    maxImageLoading : 5000,
    
    attach : function()
    {
      var bind = this;
      scriptJquery('#url').on('keyup', function()
      {
        bind.monitorLastActivity = (new Date).valueOf();
      });

      var url_element = document.getElementById("url-element");
      var myElement = scriptJquery.crtEle("p");
      myElement.innerHTML = "test";
      myElement.addClass("description");
      myElement.id = "validation";
      myElement.style.display = "none";
      url_element.appendChild(myElement);

      var body = scriptJquery('#url');
      var lastBody = '';
      var lastMatch = '';
      var video_element = scriptJquery('#type');
      (function()
      {
        // Ignore if no change or url matches
        if( body.value == lastBody || bind.currentUrl )
        {
          return;
        }

        // Ignore if delay not met yet
        if( (new Date).valueOf() < bind.monitorLastActivity + bind.monitorDelay )
        {
          return;
        }

        // Check for link
        var m = body.value.match(/https?:\/\/([-\w\.]+)+(:\d+)?(\/([-#:\w/_\.]*(\?\S+)?)?)?/);
        if( $type(m) && $type(m[0]) && lastMatch != m[0] )
        {
          if (video_element.value == 1){
            video.youtube(body.value);
          }
          else video.vimeo(body.value);
        }
        else{
         
        }

        lastBody = body.value;
      }).periodical(250);
    },

    youtube : function(url){
      // extract v from url
      var myURI = new URI(url);
      var youtube_code = myURI.attr('data')['v'];
      if( youtube_code === undefined ) {
        youtube_code = myURI.get('file');
      }
      if (youtube_code){
        (scriptJquery.ajax({
        	dataType:'html',
          format: 'html',
          url : '<?php echo $this->url(array('module' => 'video', 'controller' => 'index', 'action' => 'validation'), 'default', true) ?>',
          data : {
            'ajax' : true,
            'code' : youtube_code,
            'type' : 'youtube'
          },
          'beforeSend' : function(){
            scriptJquery('#validation').css( 'display', "block" );
            scriptJquery('#validation').html( '<?php echo $this->string()->escapeJavascript($this->translate('Checking URL...')) ;?>');
            scriptJquery('#upload-wrapper').css( 'display', "none" );
          },
          'success' : function(responseHTML)
          {
            if (responseHTML.valid){
              scriptJquery('#upload-wrapper').css( 'display', "block" );
              scriptJquery('#validation').css( 'display', "none" );
              scriptJquery('#code').value = youtube_code;
            }
            else{
              scriptJquery('#upload-wrapper').css( 'display', "none" );
              current_code = youtube_code;
              <?php $link = "<a href='javascript:void(0);' onclick='javascript:ignoreValidation();'>".$this->translate("here").'</a>'; ?>
                    scriptJquery('#validation').html( '<?php echo addslashes($this->translate("We could not find a video there - please check the URL and try again. If you are sure that the URL is valid, please click %s to continue.", $link)) ; ?>');
            }
          }
        }));
      }
    },

    vimeo :function(url){
      var myURI = new URI(url);
      var vimeo_code = myURI.get('file');
      if (vimeo_code.length > 0){
        (scriptJquery.ajax({
        	dataType:'html',
          format: 'html',
          url : '<?php echo $this->url(array('module' => 'video', 'controller' => 'index', 'action' => 'validation'), 'default', true) ?>',
          data : {
            'ajax' : true,
            'code' : vimeo_code,
            'type' : 'vimeo'
          },
          'beforeSend' : function(){
            scriptJquery('#validation').css( 'display', "block" );
            scriptJquery('#validation').html( '<?php echo $this->string()->escapeJavascript($this->translate('Checking URL...')) ;?>');
            scriptJquery('#upload-wrapper').css( 'display', "none" );
          },
          'success' : function(responseHTML)
          {
            if (responseHTML.valid){
              scriptJquery('#upload-wrapper').css( 'display', "block" );
              scriptJquery('#validation').css( 'display', "none" );
              scriptJquery('#code').value = vimeo_code;
            }
            else{
              scriptJquery('#upload-wrapper').css( 'display', "none" );
              current_code = vimeo_code;
              <?php $link = "<a href='javascript:void(0);' onclick='javascript:ignoreValidation();'>".$this->translate("here")."</a>"; ?>
              scriptJquery('#validation').html( "<?php echo $this->translate("We could not find a video there - please check the URL and try again. If you are sure that the URL is valid, please click %s to continue.", $link) ; ?>");
            }
          }
        }));
      }
    }
	}

	en4.core.runonce.add(updateTextFields);
	en4.core.runonce.add(video.attach);
	en4.core.runonce.add(function()
	{

    var contentAutocomplete = scriptJquery('#tags').selectize({
      maxItems: 10,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      render: {
        option: function(item, escape) {
          if (typeof item.label != 'undefined') {
            let content = `<div class="autocompleter-choices1">`;
            content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
            return content;
          }
        }
      },
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('controller' => 'tag', 'action' => 'suggest'), 'default', true) ?>',
          data: { text: query },
          success: function (token) {
            callback(token);
          },
          error: function () {
            callback([]);
          }
        });
      }
    });
	});

	//en4.core.runonce.add(scriptJquery('#url').value = '<?php //echo $this->url?>');

</script>