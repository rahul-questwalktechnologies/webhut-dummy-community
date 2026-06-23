<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagevideo
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<?php 
  include APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/Adintegration.tpl';
?>
<?php 
	$this->headLink()
  ->appendStylesheet($this->layout()->staticBaseUrl
    . 'application/modules/Sitepagevideo/externals/styles/style_sitepagevideo.css')
?>
<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>
<div class="sitepage_viewpages_head">
  <?php echo $this->htmlLink($this->sitepage->getHref(), $this->itemPhoto($this->sitepage, 'thumb.icon', '', array('align' => 'left'))) ?>
  <?php if(!empty($this->can_edit)):?>
    <div class="fright">
			<a href='<?php echo $this->url(array('page_id' => $this->sitepage->page_id), 'sitepage_edit', true) ?>' class='buttonlink icon_sitepages_dashboard'><?php echo $this->translate('Dashboard');?></a>
    </div>
	<?php endif;?>
  <h2>	
    <?php echo $this->sitepage->__toString() ?>	
    <?php echo $this->translate('&raquo; '); ?>
    <?php echo $this->htmlLink($this->sitepage->getHref(array('tab'=>$this->tab_selected_id)), $this->translate('Videos')) ?>

  </h2>
</div>
<?php
?>
<?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('communityad') && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.communityads', 1) && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.advideocreate', 3) && $page_communityad_integration && Engine_Api::_()->sitepage()->showAdWithPackage($this->sitepage)): ?>
  <div class="layout_right" id="communityad_videocreate">

<?php
			echo $this->content()->renderWidget("communityad.ads", array( "itemCount"=>Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.advideocreate', 3),"loaded_by_ajax"=>0,'widgetId'=>"page_videocreate")); 			 
		?>
  </div>
<?php endif; ?>
<div class="layout_middle">

  <script type="text/javascript">
    var current_code;
    var ignoreValidation = function(){
      scriptJquery('#upload-wrapper').css("display","block");
      scriptJquery('#validation').css("display","none");
      scriptJquery('#code').val(current_code);
      scriptJquery('#ignore').val(true);
    }
    var updateTextFields = function()
    {
      var video_element = document.getElementById("type");
      var url_element = document.getElementById("url-wrapper");
      var file_element = document.getElementById("file-wrapper");
      var submit_element = document.getElementById("upload-wrapper");

      // clear url if input field on change
      //$('code').value = "";
      scriptJquery('#upload-wrapper').css('display','none');

      // If video source is empty
      if (video_element.value == 0)
      {
        scriptJquery('#url').val("");
        file_element.style.display = "none";
        url_element.style.display = "none";
        return;
      }

      if (scriptJquery('#code').val() && scriptJquery('#url').val())
      {
        scriptJquery('#type-wrapper').css('display','none');
        file_element.style.display = "none";
        scriptJquery('#upload-wrapper').css('display','none');
        return;
      }

      // If video source is youtube or vimeo
      if (video_element.value == 1 || video_element.value == 2)
      {
        scriptJquery('#url').val("");
        scriptJquery('#code').val("");
        file_element.style.display = "none";
        url_element.style.display = "block";
        return;
      }

      // If video source is from computer
      if (video_element.value == 3)
      {
        scriptJquery('#url').val("");
        scriptJquery('#code').val("");
        file_element.style.display = "block";
        url_element.style.display = "none";
        return;
      }

      // if there is video_id that means this form is returned from uploading because some other required field
      if (scriptJquery('#id').val())
      {
        scriptJquery('#type-wrapper').css("display","none");
        file_element.style.display = "none";
        scriptJquery('#upload-wrapper').css("display","block");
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
        myElement.html("test");
        myElement.addClass("description");
        myElement.attr("id", "validation");
        myElement.css("display","none");
        scriptJquery(myElement).injectSeaoCustom(url_element);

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

      youtube : function(url){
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
          en4.core.request.send(scriptJquery.ajax({
            'format': 'html',
            'url' : '<?php echo $this->url(array('module' => 'sitepagevideo', 'controller' => 'index', 'action' => 'validation'), 'default', true) ?>',
            'data' : {
              'ajax' : true,
              'code' : youtube_code,
              'type' : 'youtube'
            },
            'beforeSend' : function(){
              scriptJquery('#validation').css("display","block");
              scriptJquery('#validation').html('<?php echo $this->string()->escapeJavascript($this->translate('Checking URL...')); ?>');
              scriptJquery('#upload-wrapper').css("display","none");
            },
            'success' : function(responseHTML)
            {
              scriptJquery('#dump_data_storage_here').html(responseHTML)
              if (valid){
                scriptJquery('#upload-wrapper').css("display","block");
                scriptJquery('#validation').css("display","none");
                scriptJquery('#code').val(youtube_code);
              }
              else{
                scriptJquery('#upload-wrapper').css("display","none");
                current_code = youtube_code;
                scriptJquery('#validation').html('<?php echo addslashes($this->translate("We could not find a video there - please check the URL and try again. If you are sure that the URL is valid, please click %s to continue.", $this->imageUpload)); ?>');
              }
            }
          }));
        }
      },

      vimeo :function(url){
        var myURI = new URL(url)
        let myURILength = myURI.pathname.split('/').length;
        var vimeo_code = myURI.pathname.split('/')[myURILength - 1];

        if (vimeo_code.length > 0){
          en4.core.request.send(scriptJquery.ajax({
            'format': 'html',
            'url' : '<?php echo $this->url(array('module' => 'sitepagevideo', 'controller' => 'index', 'action' => 'validation'), 'default', true) ?>',
            'data' : {
              'ajax' : true,
              'code' : vimeo_code,
              'type' : 'vimeo'
            },
            'beforeSend' : function(){
              scriptJquery('#validation').css("display","block");
              scriptJquery('#validation').html('<?php echo $this->string()->escapeJavascript($this->translate('Checking URL...')); ?>');
              scriptJquery('#upload-wrapper').css("display","none");
            },
            'success' : function(responseHTML)
            {
              scriptJquery('#dump_data_storage_here').html(responseHTML)
              if (valid){
                scriptJquery('#upload-wrapper').css("display","block");
                scriptJquery('#validation').css("display","none");
                scriptJquery('#code').val(vimeo_code);
              }
              else{
                scriptJquery('#upload-wrapper').css("display","none");
                current_code = vimeo_code;
                scriptJquery('#validation').html("<?php echo $this->translate("We could not find a video there - please check the URL and try again. If you are sure that the URL is valid, please click %s to continue.", $this->imageUpload); ?>");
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

      scriptJquery('#tags').selectize({
        maxItems: 10,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('controller' => 'tag', 'action' => 'suggest'), 'default', true) ?>',
            data: { value: query },
            success: function (transformed) {
              callback(transformed);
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
</div>


<div id="dump_data_storage_here" style="display:none;"></div>
