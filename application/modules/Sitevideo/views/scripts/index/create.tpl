<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitevideo/externals/scripts/core.js'); ?>
<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitevideo/externals/styles/style_sitevideo.css'); ?>
<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'seaocore', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
));
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">

    window.addEventListener('DOMContentLoaded', function(){
        var e4 = scriptJquery('#channel_url_msg-wrapper');
        scriptJquery('#channel_url_msg-wrapper').css('display', 'none');

        var channelurlcontainer = scriptJquery('#channel_url-element');
        var language = '<?php echo $this->string()->escapeJavascript($this->translate('Check Availability')) ?>';
        var newdiv = document.createElement('div');
        newdiv.id = 'url_varify';
        newdiv.innerHTML = "<a href='javascript:void(0);'  name='check_availability' id='check_availability' onclick='ChannelUrlBlur();return false;' class='check_availability_button'>" + language + "</a> <br />";

        scriptJquery(newdiv).insertBefore(channelurlcontainer[0].childNodes[2]);

        //Create Search Button for Youtube videos
        if (scriptJquery('#youtube_channel_url-element').length) {
            var channelurlcontainer = scriptJquery('#youtube_channel_url-element');
            var language = '<?php echo $this->string()->escapeJavascript($this->translate('Get Channel')) ?>';
            var newdiv = document.createElement('div');
            newdiv.id = 'youtube_channel_seach_div';
            newdiv.innerHTML = "<a href='javascript:void(0);'  name='youtube_channel_seach' id='youtube_channel_seach' onclick='en4.sitevideo.youtubeChannel.searchVideo();return false;' class='check_availability_button'>" + language + "</a> <br />";
            scriptJquery(newdiv).insertBefore(channelurlcontainer[0].childNodes[2]);
        }
        //Create Search Button for Youtube channels
        if (scriptJquery('#youtube_channel_keyword-element').length) {
            var channelurlcontainer = scriptJquery('#youtube_channel_keyword-element');
            var language = '<?php echo $this->string()->escapeJavascript($this->translate('Find Channel')) ?>';
            var newdiv = document.createElement('div');
            newdiv.id = 'youtube_channel_keyword_seach_div';
            newdiv.innerHTML = "<a href='javascript:void(0);'  name='youtube_channel_seach' id='youtube_channel_keyword_seach' onclick='en4.sitevideo.youtubeChannel.searchChannel();return false;' class='check_availability_button'>" + language + "</a> <br />";
            scriptJquery(newdiv).insertBefore(channelurlcontainer[0].childNodes[2]);
        }
    });

    function ChannelUrlBlur(channel_id) {
        if (scriptJquery('#channel_url_alert')[0] == null) {
            var channelurlcontainer = scriptJquery('#channel_url-element');
            var newdiv = document.createElement('span');
            newdiv.id = 'channel_url_alert';
            newdiv.innerHTML = '<img src="' + en4.core.staticBaseUrl + 'application/modules/Sitevideo/externals/images/loading.gif" />';
            scriptJquery(newdiv).insertBefore(channelurlcontainer[0].childNodes[3]);
        }
        else {
            scriptJquery('#channel_url_alert')[0].innerHTML = '<img src="' + en4.core.staticBaseUrl + 'application/modules/Sitevideo/externals/images/loading.gif" />';
        }
        //alert(scriptJquery('#channel_url')[0].value);
        var channel_url = scriptJquery('#channel_url')[0].value;
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'sitevideo/index/channelurlvalidation',
            method: 'get',
            dataType: 'json',
            data: {
                channel_url: channel_url, check_url: 1,
                channel_id: channel_id,
                format: 'html'
            },
            success: function (responseJSON) {
                if (responseJSON.success == 0) {
                    scriptJquery('#channel_url_alert')[0].innerHTML = responseJSON.error_msg;
                    if (scriptJquery('#channel_url_alert').length) {
                        scriptJquery('#channel_url_alert')[0].innerHTML = responseJSON.error_msg;
                    }
                }
                else {
                    scriptJquery('#channel_url_alert')[0].innerHTML = responseJSON.success_msg;
                    if (scriptJquery('#channel_url_alert').length) {
                        scriptJquery('#channel_url_alert')[0].innerHTML = responseJSON.success_msg;
                    }
                }
            }
        }));
    }


    <?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.tags.enabled', 1)): ?>
        en4.core.runonce.add(function ()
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
                      return `<div id=${item.id} class="autocompleter-choices1">
                        <span class="autocompleter-choice1">${item.label}</span>
                      </div>`;
                    }
                  }
                },
                load: function(query, callback) {
                  if (!query.length) return callback();
                  scriptJquery.ajax({
                    url: '<?php echo $this->url(array('module' => 'seaocore', 'controller' => 'index', 'action' => 'tag-suggest', 'resourceType' => 'sitevideo_channel'), 'default', true) ?>',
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
    <?php endif; ?>

    var getProfileType = function (category_id) {
        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbtable('channelCategories', 'sitevideo')->getMapping(array('category_id', 'profile_type'))); ?>;
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type;
        }
        return 0;
    }
    en4.core.runonce.add(function () {
        var defaultProfileId = '<?php echo '0_0_' . $this->defaultProfileId ?>' + '-wrapper';
        if ( scriptJquery( '#' + defaultProfileId ).length > 0 ) {
            scriptJquery( '#' + defaultProfileId ).css( 'display', 'none' );
        }
    });
</script>
<?php echo $this->form->render($this) ?>
<script>
    en4.sitevideo.youtubeChannel.checkChannelUrl = '<?php echo $this->url(array('action' => 'channel-exists'), 'sitevideo_general', true) ?>';
    en4.sitevideo.youtubeChannel.api_key = '<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.youtube.apikey'); ?>';
    window.addEventListener('DOMContentLoaded', function(){
        if (scriptJquery('#youtube_channel_url').length && scriptJquery('#youtube_channel_url')[0].value != '') {
            en4.sitevideo.youtubeChannel.searchVideo();
        }
    });
</script>

<div class="channel-video-list">
    <div class="seaocore_view_more" id="loding_image" style="display: none;">
        <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' style='margin-right: 5px;' />
        <?php echo $this->translate("Loading ...") ?>
    </div>
    
    <div id="chk-select-div" style="display:none;">
            <br />
            <input id="chk-select"  type="checkbox" onclick="en4.sitevideo.youtubeChannel.selectAll(this)"><label>Select All Videos</label>
    </div>
    <ul id="channel_videos">

    </ul>
    <div id="prev_button" style="display:none;" onclick="en4.sitevideo.youtubeChannel.previousPage()"><i class="fa fa-angle-double-left"></i>Prev</div><div id="next_button" style="display:none;" onclick="en4.sitevideo.youtubeChannel.nextPage()">Next<i class="fa fa-angle-double-right"></i></div>
</div>
<div id="channel_list_div" style="display:none;" class="popup_element">
    <ul id="channel_list">

    </ul>
    <div id="channel_prev_button" style="display:none;" onclick="en4.sitevideo.youtubeChannel.previousPage()"><i class="fa fa-angle-double-left"></i>Prev</div><div id="channel_next_button" style="display:none;" onclick="en4.sitevideo.youtubeChannel.nextPage()">Next<i class="fa fa-angle-double-right"></i></div>
</div>

