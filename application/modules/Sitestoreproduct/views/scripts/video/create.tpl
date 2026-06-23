<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<?php
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitestoreproduct/externals/styles/style_sitestoreproduct.css');
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitestoreproduct/externals/styles/style_sitestoreproduct_dashboard.css');
?>
<?php 
  include_once APPLICATION_PATH . '/application/modules/Sitestoreproduct/views/scripts/Adintegration.tpl';
?>
<?php if ($this->can_edit): ?>
  <?php include_once APPLICATION_PATH . '/application/modules/Sitestoreproduct/views/scripts/_DashboardNavigation.tpl'; ?>
  <div class="sr_sitestoreproduct_dashboard_content">
  <?php else: ?>
		<div class="sr_sitestoreproduct_view_top">
			<?php echo $this->htmlLink($this->sitestoreproduct->getHref(), $this->itemPhoto($this->sitestoreproduct, 'thumb.icon', '', array('align' => 'left'))) ?>
			<h2>	
				<?php echo $this->sitestoreproduct->__toString() ?>	
				<?php echo $this->translate('&raquo; '); ?>
				<?php echo $this->htmlLink($this->sitestoreproduct->getHref(array('tab'=>$this->tab_selected_id)), $this->translate('Videos')) ?>
			</h2>
	  </div>
		<?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('communityad') && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.communityads', 1) && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.advideocreate', 3)  && $review_communityad_integration): ?>
			<div class="layout_right" id="communityad_videocreate">
			<?php echo $this->content()->renderWidget("sitestoreproduct.review-ads", array('limit' => Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.advideocreate', 3), 'tab' => 'advideocreate', 'communityadid' => 'communityad_videocreate', 'isajax' => 0)); ?>
			</div>
      <div class="layout_middle">
		<?php endif; ?>
<?php endif; ?>
        
<?php
//
?>


<?php if ($this->can_edit): ?>
  <?php echo $this->partial('application/modules/Sitestoreproduct/views/scripts/dashboard/header.tpl', array('sitestoreproduct' => $this->sitestoreproduct)); ?>
<?php endif; ?>
        
  <script type="text/javascript">
    var current_code;
    var ignoreValidation = function(){
      scriptJquery('#upload-wrapper').css( 'display', 'block' );                                             
      scriptJquery('#validation').css( 'display', 'none' );                                             
      scriptJquery('#code').val(current_code);
      scriptJquery('#ignore').val(true);
    }
    var updateTextFields = function()
    {
      var video_element = scriptJquery("#type");
      var url_element = scriptJquery("#url-wrapper");
      var file_element = scriptJquery("#file-wrapper");
      var submit_element = scriptJquery("#upload-wrapper");

      // clear url if input field on change
      //scriptJquery('#code').value = "";
      scriptJquery('#upload-wrapper').css( 'display', 'none' );                                             

      // If video source is empty
      if (video_element.val() == 0)
      {
        scriptJquery('#url').val("");
        file_element.css('display', 'none');
        url_element.css('display', 'none');
        return;
      }

      if (scriptJquery('#code').val() && scriptJquery('#url').val())
      {
        scriptJquery('#type-wrapper').css( 'display', 'none' );                                             
        file_element.css('display', 'none');
        scriptJquery('#upload-wrapper').css( 'display', 'block' );                                             
        return;
      }

      // If video source is youtube or vimeo
      if (video_element.val() == 1 || video_element.val() == 2)
      {
        scriptJquery('#url').val("");
        scriptJquery('#code').val("");
        file_element.css('display', 'none');
        url_element.css('display', 'block');
        return;
      }

      // If video source is from computer
      if (video_element.val() == 3)
      {
        scriptJquery('#url').val("");
        scriptJquery('#code').val("");
        file_element.css('display', 'block');
        url_element.css('display', 'none');
        return;
      }

      // if there is video_id that means this form is returned from uploading because some other required field
      if (scriptJquery('#id').val())
      {
        scriptJquery('#type-wrapper').css( 'display', 'none' );                                             
        file_element.css('display', 'none');
        scriptJquery('#upload-wrapper').css( 'display', 'block' );                                             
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
      { console.log('poiu');
        var bind = this;
        scriptJquery('#url').on('keyup', function()
        {
          bind.monitorLastActivity = (new Date).valueOf();
        });

        var url_element = scriptJquery("#url-element");
        var myElement = scriptJquery.crtEle("p",{});
        myElement.html("test");
        myElement.addClass("description");
        myElement.attr("id","validation");
        myElement.css("display","none");
        url_element.append(myElement);

        var body = scriptJquery('#url');
        var lastBody = '';
        var lastMatch = '';
        var video_element = scriptJquery('#type');
        setInterval(function()
        {
          // Ignore if no change or url matches
          if( body.val() == lastBody || bind.currentUrl )
          {
            return;
          }

          // Ignore if delay not met yet
          if( (new Date).valueOf() < bind.monitorLastActivity + bind.monitorDelay )
          {
            return;
          }

          // Check for link
          var m = body.val().match(/https?:\/\/([-\w\.]+)+(:\d+)?(\/([-#:\w/_\.]*(\?\S+)?)?)?/);
          if( $type(m) && $type(m[0]) && lastMatch != m[0] )
          {
            if (video_element.val() == 1){
              video.youtube(body.val());
            }
            else video.vimeo(body.val());
          }
          else{
         
          }

          lastBody = body.val();
        }, 250);
      },

      youtube : function(url){console.log('youtube');
        // extract v from url
        var myURI = new URL(url)
        var youtube_code = myURI.searchParams.get('v');
        if ( !youtube_code || youtube_code === undefined) {
          if(myURI.hostname == 'youtu.be' || myURI.hostname == 'youtube') {
            youtube_code = myURI.pathname.split('/')[1];
          }
          else {
            scriptJquery('#upload-wrapper').css('display','none');
            return;
          }
        }

        if (youtube_code){
          (scriptJquery.ajax({
            'url' : '<?php echo $this->url(array('module' => 'sitestoreproduct', 'controller' => 'video', 'action' => 'validation'), 'default', true) ?>',
            'dataType' : 'json',
            'data' : {
              'format' : 'json',
              'ajax' : true,
              'code' : youtube_code,
              'type' : 'youtube'
            },
            'beforeSend' : function(){
              scriptJquery('#validation').css( 'display', 'block' );                                             
              scriptJquery('#validation').html( '<?php echo $this->string()->escapeJavascript($this->translate('Checking URL...')); ?>');
              scriptJquery('#upload-wrapper').css( 'display', 'none' );                                             
            },
            'success' : function(responseJSON)
            {
              if (responseJSON.valid){
                scriptJquery('#upload-wrapper').css( 'display', 'block' );                         
                scriptJquery('#validation').css( 'display', 'none' );                                             
                scriptJquery('#code').val(youtube_code);
              }
              else{
                scriptJquery('#upload-wrapper').css( 'display', 'none' );                          
                current_code = youtube_code;
                scriptJquery('#validation').html( '<?php echo addslashes($this->translate("We could not find a video there - please check the URL and try again. If you are sure that the URL is valid, please click %s to continue.", $this->imageUpload)); ?>');
              }
            }
          }));
        }
      },

      vimeo :function(url){
        var myURI = new URL(url)
        var vimeo_code = myURI.pathname.split('/')[1];
        if (vimeo_code.length > 0){
          (scriptJquery.ajax({
            'url' : '<?php echo $this->url(array('module' => 'sitestoreproduct', 'controller' => 'video', 'action' => 'validation'), 'default', true) ?>',
            'dataType' : 'json',
            'data' : {
              'format' : 'json',
              'ajax' : true,
              'code' : vimeo_code,
              'type' : 'vimeo'
            },
            'beforeSend' : function(){
              scriptJquery('#validation').css( 'display', 'block' );                                             
              scriptJquery('#validation').html( '<?php echo $this->string()->escapeJavascript($this->translate('Checking URL...')) ; ?>');
              scriptJquery('#upload-wrapper').css( 'display', 'none' );                                             
            },
            'success' : function(responseJSON)
            {
              if (responseJSON.valid){
                scriptJquery('#upload-wrapper').css( 'display', 'block' );                                             
                scriptJquery('#validation').css( 'display', 'none' );                                             
                scriptJquery('#code').val(vimeo_code);
              }
              else{
                scriptJquery('#upload-wrapper').css( 'display', 'none' );                                             
                current_code = vimeo_code;
                scriptJquery('#validation').html( "<?php echo $this->translate("We could not find a video there - please check the URL and try again. If you are sure that the URL is valid, please click %s to continue.", $this->imageUpload) ; ?>");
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
      var contentAutocomplete =scriptJquery('#tags').selectize({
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
            ${token.id}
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
  </script>

  <?php echo $this->form->render($this); ?>


<?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('communityad') && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.communityads', 1) && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.advideocreate', 3) && $review_communityad_integration ): ?>
</div>
<?php endif; ?>
<?php if ($this->can_edit): ?>
	</div>
</div>
<?php endif; ?>
