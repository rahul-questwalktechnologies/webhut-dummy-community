<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent.css');
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent_dashboard.css');
?>

<script type='text/javascript'>
    function toggles(switchElement) {
        if (switchElement.val() == '1') {
            scriptJquery('#upload').attr('style','display:none');
            scriptJquery('#search').attr('style','display:block');
        }
        else {
            scriptJquery('#upload').attr('style','display:block');
            scriptJquery('#search').attr('style','display:none');
        }
    }
</script>

<?php if ($this->canEdit): ?>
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
    <?php endif; ?>

    <div id="box">
        <h3><?php echo $this->translate("Event Videos"); ?></h3>
        <div class="siteevent_video_add_options" >
            <p><?php echo $this->translate('You may add a video to your event either by choosing from your existing videos, or by posting a new video:') ?></p>
            <div>
                <?php if ($this->display == 0): ?>
                    <input type="radio"  name="video" value="1"  onClick="toggles(this);"  checked/><?php echo $this->translate('Choose from your existing videos') ?>
                <?php else: ?>
                    <input type="radio"  name="video" value="1"  onClick="toggles(this);"  /> <?php echo $this->translate('Search your video') ?>
                <?php endif; ?>
            </div>	
            <div>
                <?php if ($this->display == 0): ?>
                    <input type="radio"  name="video" value="0"  onClick="toggles(this);" /> <?php echo $this->translate('Post New Video') ?>   
                <?php else: ?>
                    <input type="radio"  name="video" value="0"  onClick="toggles(this);" checked /> <?php echo $this->translate('Upload New video') ?>
                <?php endif; ?>
            </div>
        </div>
        <div class="siteevent_video_add_source">
            <div id='search'>
                <form id='video_selected' method='post' action='<?php echo $this->url(array('action' => 'load', 'content_id' => $this->content_id, 'event_id' => $this->event_id), "siteevent_video_upload") ?>' class="global_form">
                    <div>
                        <div>
                            <?php if (!empty($this->message)): ?>
                                <div class="tip"> 
                                    <span>
                                        <?php echo $this->message; ?>
                                    </span>
                                </div>
                            <?php endif; ?>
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
                    <?php $url = $this->url(array('action' => 'manage'), 'video_general'); ?>
                    <?php echo $this->translate('You have already uploaded the maximum number of videos allowed.'); ?>
                    <?php echo $this->translate('If you would like to upload a new video, please %1$sdelete%2$s an old one first.', "<a href='$url'>", "</a>"); ?>
                </span>
            </div>
        <?php else: ?>
            <?php echo $this->form->render($this); ?>
        <?php endif; ?>
    </div>
    <?php if ($this->canEdit): ?>
    </div>
    </div>
<?php endif; ?>

<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function() {
        <?php if ($this->display == 1): ?>
            scriptJquery('#upload').attr('style','display:block');
            scriptJquery('#search').attr('style','display:none');
        <?php endif; ?>

        <?php if (empty($this->videoCount)): ?>
            scriptJquery('#upload').attr('style','display:block');
            scriptJquery('#box').attr('style','display:none');
            scriptJquery('#search').attr('style','display:none');
        <?php endif; ?>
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
        if(document.getElementById('searchtext')) {
          var contentAutocomplete = scriptJquery('#searchtext').selectize({
            maxItems: 1,
            valueField: 'label',
            labelField: 'label',
            searchField: 'label',
            render: {
              option: function(item, escape) {
                if (typeof item.label != 'undefined') {
                  let content = `<div id=${item.id} class="autocompleter-choices1">`;
                  if (typeof item.photo != 'undefined') {
                    content += `<span class="autocompleter-choice1">${item.photo}</span>`;  
                  }
                  content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
                  return content;
                }
              }
            },
            onItemAdd: function(value, $item) {
                scriptJquery('#video_id').val(this.options[value].id);
            },
            load: function(query, callback) {
              if (!query.length) return callback();
              scriptJquery.ajax({
                url: '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'video', 'action' => 'suggest',), 'default', true) ?>',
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

        scriptJquery('#upload-wrapper').attr('style','display:none');

        // If video source is empty
        if (video_element.val() == 0)
        {
            scriptJquery('#url').val();
            file_element.attr('style','display:none');
            url_element.attr('style','display:none');
            return;
        }

        if ( scriptJquery('#code').val() && scriptJquery('#url').val() )
        {
            scriptJquery('#type-wrapper').attr('style','display:none');
            file_element.attr('style','display:none');
            scriptJquery('#upload-wrapper').attr('style','display:block');
            return;
        }

        // If video source is youtube or vimeo
        if (video_element.val() == 1 || video_element.val() == 2)
        {
            scriptJquery('#url').val();
            scriptJquery('#code').val();
            file_element.attr('style','display:none');
            url_element.attr('style','display:block');
            return;
        }

        // If video source is from computer
        if (video_element.val() == 3)
        {
            scriptJquery('#url').val();
            scriptJquery('#code').val();
            file_element.attr('style','display:block');
            url_element.attr('style','display:none');
            return;
        }

        // if there is video_id that means this form is returned from uploading because some other required field
        if ( scriptJquery('#id').val() )
        {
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
            scriptJquery('#url').on('keyup', function()
            {
                bind.monitorLastActivity = (new Date).valueOf();
            });

            var url_element = document.getElementById("url-element");
            var myElement = scriptJquery.crtEle("p");
            myElement.html("test");
            myElement.addClass("description");
            myElement.attr("id" , "validation");
            myElement.attr('style','display:none');
            url_element.appendChild(myElement);

            var body = scriptJquery('#url');
            var lastBody = '';
            var lastMatch = '';
            var video_element = scriptJquery('#type');
            (function()
            {
                // Ignore if no change or url matches
                if (body.value == lastBody || bind.currentUrl)
                {
                    return;
                }

                // Ignore if delay not met yet
                if ((new Date).valueOf() < bind.monitorLastActivity + bind.monitorDelay)
                {
                    return;
                }

                // Check for link
                var m = body.value.match(/http:\/\/([-\w\.]+)+(:\d+)?(\/([-#:\w/_\.]*(\?\S+)?)?)?/);
                if ($type(m) && $type(m[0]) && lastMatch != m[0])
                {
                    if (video_element.val() == 1) {
                        video.youtube(body.value);
                    }
                    else
                        video.vimeo(body.value);
                }
                else {

                }

                lastBody = body.value;
            }).periodical(250);
        },
        youtube: function(url) {
            // extract v from url
            var myURI = new URI(url);
            var youtube_code = myURI.children('data')['v'];
            if (youtube_code === undefined) {
                youtube_code = myURI.children('file');
            }
            if (youtube_code) {
                en4.core.request.send(scriptJquery.ajax({
                    'dataType':'html',
                    'format': 'html',
                    'url': '<?php echo $this->url(array('module' => 'video', 'controller' => 'index', 'action' => 'validation'), 'default', true) ?>',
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
                    'success': function(responseHTML)
                    {
                        if (valid) {
                            scriptJquery('#upload-wrapper').attr('style','display:block');
                            scriptJquery('#validation').attr('style','display:none');
                            scriptJquery('#code').val(youtube_code);
                        }
                        else {
                            scriptJquery('#upload-wrapper').attr('style','display:none');
                            current_code = youtube_code;
<?php $link = "<a href='javascript:void(0);' onclick='javascript:ignoreValidation();'>" . $this->translate("here") . '</a>'; ?>
                            scriptJquery('#validation').html('<?php echo addslashes($this->translate("We could not find a video there - please check the URL and try again. If you are sure that the URL is valid, please click %s to continue.", $link)); ?>');
                        }
                    }
                }));
            }
        },
        vimeo: function(url) {
            var myURI = new URI(url);
            var vimeo_code = myURI.children('file');
            if (vimeo_code.length > 0) {
                en4.core.request.send(scriptJquery.ajax({
                    'dataType':'html',
                    'format': 'html',
                    'url': '<?php echo $this->url(array('module' => 'video', 'controller' => 'index', 'action' => 'validation'), 'default', true) ?>',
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
                        if (valid) {
                            scriptJquery('#upload-wrapper').attr('style','display:block');
                            scriptJquery('#validation').attr('style','display:none');
                            scriptJquery('#code').val(vimeo_code);
                        }
                        else {
                            scriptJquery('#upload-wrapper').attr('style','display:none');
                            current_code = vimeo_code;
<?php $link = "<a href='javascript:void(0);' onclick='javascript:ignoreValidation();'>" . $this->translate("here") . "</a>"; ?>
                            scriptJquery('#validation').html("<?php echo $this->translate("We could not find a video there - please check the URL and try again. If you are sure that the URL is valid, please click %s to continue.", $link); ?>");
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