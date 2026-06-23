<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
    $this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent.css');
    $this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent_dashboard.css');
    include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/Adintegration.tpl';

    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
    $headScript = new Zend_View_Helper_HeadScript();
    $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<?php if ($this->can_edit): ?>
    <?php include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/_DashboardNavigation.tpl'; ?>
    <div class="siteevent_dashboard_content">
<?php else: ?>
    <div class="siteevent_view_top">
        <?php echo $this->htmlLink($this->siteevent->getHref(), $this->itemPhoto($this->siteevent, 'thumb.icon', '', array('align' => 'left'))) ?>
        <h2>	
            <?php echo $this->siteevent->__toString() ?>	
            <?php echo $this->translate('&raquo; '); ?>
            <?php echo $this->htmlLink($this->siteevent->getHref(array('tab' => $this->content_id)), $this->translate('Videos')) ?>
        </h2>
    </div>
    <?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('communityad') && Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.communityads', 1) && Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.advideocreate', 3) && $event_communityad_integration): ?>
        <div class="layout_right" id="communityad_videocreate">
					<?php echo $this->content()->renderWidget("communityad.ads", array( "itemCount"=>Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.advideocreate', 3),"loaded_by_ajax"=>0,'widgetId'=>'event_advideocreate'));?>
        </div>
        <div class="layout_middle">
    <?php endif; ?>
<?php endif; ?>

<?php if ($this->can_edit): ?>
    <?php echo $this->partial('application/modules/Siteevent/views/scripts/dashboard/header.tpl', array('siteevent' => $this->siteevent)); ?>
<?php endif; ?>

<script type="text/javascript">
    var current_code;
    var ignoreValidation = function() {
        scriptJquery('#upload-wrapper').attr('style','display:block');
        scriptJquery('#validation').attr('style','display:none');
        scriptJquery('#code').val(current_code);
        scriptJquery('#ignore').val(true);
    }
    var updateTextFields = function()
    {
        var video_element = scriptJquery("#type");
        var url_element = scriptJquery("#url-wrapper");
        var file_element = scriptJquery("#file-wrapper");
        var submit_element = scriptJquery("#upload-wrapper");
        var rotation_element = scriptJquery("#rotation-wrapper");

        // clear url if input field on change
        //scriptJquery('#code').val("");
        scriptJquery('#upload-wrapper').css("display","none");

        // If video source is empty
        if (video_element.val() == 0) {
            scriptJquery('#url').val("");
            file_element.attr('style','display:none');
            url_element.attr('style','display:none');
            rotation_element.attr('style','display:none');
            return;
        }

        if ( scriptJquery('#code').val() && scriptJquery('#url').val() ) {
            scriptJquery('#type-wrapper').attr('style','display:none');
            file_element.attr('style','display:none');
            scriptJquery('#upload-wrapper').attr('style','display:block');
            return;
        }

        // If video source is youtube or vimeo
        if (video_element.val() == 1 || video_element.val() == 2)
        {
            scriptJquery('#url').val("");
            scriptJquery('#code').val("");
            file_element.attr('style','display:none');
            url_element.attr('style','display:block');
            rotation_element.attr('style','display:none');
            return;
        }

        // If video source is from computer
        if (video_element.val() == 3) {
            scriptJquery('#url').val("");
            scriptJquery('#code').val("");
            file_element.attr('style','display:block');
            rotation_element.attr('style','display:block');
            url_element.attr('style','display:none');
            return;
        }

        // if there is video_id that means this form is returned from uploading because some other required field
        if ( scriptJquery('#id').val() ) {
            scriptJquery('#type-wrapper').attr('style','display:none');
            file_element.attr('style','display:none');
            scriptJquery('#upload-wrapper').attr('style','display:block');
            return;
        }

    }
    var video = {
        active: false,
        debug: false,
        currentUrl: null,
        currentTitle: null,
        currentDescription: null,
        currentImage: 0,
        currentImageSrc: null,
        imagesLoading: 0,
        images: [],
        maxAspect: (10 / 3), //(5 / 2), //3.1,

        minAspect: (3 / 10), //(2 / 5), //(1 / 3.1),

        minSize: 50,
        maxPixels: 500000,
        monitorInterval: null,
        monitorLastActivity: false,
        monitorDelay: 500,
        maxImageLoading: 5000,
        attach: function()
        {
            var bind = this;
            scriptJquery('#url').on('keyup', function() {
              bind.monitorLastActivity = (new Date).valueOf();
            });

            var url_element = scriptJquery("#url-element");
            var myElement = scriptJquery.crtEle("p",{});
            myElement.html("test");
            myElement.addClass("description");
            myElement.attr("id","validation");
            myElement.css("display","none");
            url_element.append(myElement);

            // var url_element = document.getElementById("url-element");
            // var myElement = scriptJquery.crtEle("p");
            // myElement.html("test");
            // myElement.addClass("description");
            // myElement.attr("id","validation");
            // myElement.attr('style','display:none');
            // url_element.appendChild(myElement);

            var body = scriptJquery('#url');
            var lastBody = '';
            var lastMatch = '';
            var video_element = scriptJquery('#type');
            setInterval(function() {
                // Ignore if no change or url matches
                if (body.val() == lastBody || bind.currentUrl){
                    return;
                }

                // Ignore if delay not met yet
                if ((new Date).valueOf() < bind.monitorLastActivity + bind.monitorDelay) {
                    return;
                }

                // Check for link
                var m = body.val().match(/https?:\/\/([-\w\.]+)+(:\d+)?(\/([-#:\w/_\.]*(\?\S+)?)?)?/);
                if ($type(m) && $type(m[0]) && lastMatch != m[0])
                {
                    if (video_element.val() == 1) {
                        video.youtube(body.val());
                    }
                    else{
                        video.vimeo(body.val());
                    }
                }
                else {

                }

                lastBody = body.val();
            },250);
        },
        youtube: function(url) {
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

            if (youtube_code) {
                en4.core.request.send(scriptJquery.ajax({
                    // 'dataType':'json',
                    // 'format': 'html',
                    'url': '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'video', 'action' => 'validation',), 'default', true) ?>',
                    'data': {
                        'ajax': true,
                        'code': youtube_code,
                        'type': 'youtube'
                    },
                    'beforeSend': function() {
                        scriptJquery('#validation').attr('style','display:block');
                        scriptJquery('#validation').html('<?php echo $this->string()->escapeJavascript($this->translate('Checking URL...')); ?>');
                        scriptJquery('#upload-wrapper').attr('style','display:none');
                    },
                    'success': function()
                    {
                        // if (valid) {
                            scriptJquery('#upload-wrapper').attr('style','display:block');
                            scriptJquery('#validation').attr('style','display:none');
                            scriptJquery('#code').val(youtube_code);
                        // }
                        // else {
                        //     scriptJquery('#upload-wrapper').attr('style','display:none');
                        //     current_code = youtube_code;
                        //     scriptJquery('#validation').html('<?php echo addslashes($this->translate("We could not find a video there - please check the URL and try again. If you are sure that the URL is valid, please click %s to continue.", $this->imageUpload)); ?>');
                        // }
                    }
                }));
            }
        },
        vimeo: function(url) {
            var myURI = new URL(url);
            var vimeo_code = myURI.pathname.split('/')[1];
            if (vimeo_code.length > 0) {
                en4.core.request.send(scriptJquery.ajax({
                    // 'dataType':'html',
                    // 'format': 'html',
                    'url': '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'video', 'action' => 'validation',), 'default', true) ?>',
                    'data': {
                        'ajax': true,
                        'code': vimeo_code,
                        'type': 'vimeo'
                    },
                    'beforeSend': function() {
                        scriptJquery('#validation').attr('style','display:block');
                        scriptJquery('#validation').html('<?php echo $this->string()->escapeJavascript($this->translate('Checking URL...')); ?>');
                        scriptJquery('#upload-wrapper').attr('style','display:none');
                    },
                    'success': function(responseHTML)
                    {
                        // if (valid) {
                            scriptJquery('#upload-wrapper').attr('style','display:block');
                            scriptJquery('#validation').attr('style','display:none');
                            scriptJquery('#code').val(vimeo_code);
                        // }
                        // else {
                        //     scriptJquery('#upload-wrapper').attr('style','display:none');
                        //     current_code = vimeo_code;
                        //     scriptJquery('#validation').html("<?php echo $this->translate("We could not find a video there - please check the URL and try again. If you are sure that the URL is valid, please click %s to continue.", $this->imageUpload); ?>");
                        // }
                    }
                }));
            }
        }
    }

    en4.core.runonce.add(updateTextFields);
    en4.core.runonce.add(video.attach);

    en4.core.runonce.add(function()
    {
        if(document.getElementById('tags')) {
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
        }
    });
</script>

<?php echo $this->form->render($this); ?>

<?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('communityad') && Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.communityads', 1) && Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.advideocreate', 3) && $event_communityad_integration): ?>
    </div>
<?php endif; ?>
        
<?php if ($this->can_edit): ?>
    </div>
    </div>
<?php endif; ?>
