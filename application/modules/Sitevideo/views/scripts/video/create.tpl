<style>
  #video_upload_form_right_content ul.form-options-wrapper li:last-child{ /*  height: 100px; */ }
  <?php if (Engine_Api::_()->seaocore()->isMobile()): ?>
    #form-upload #submit-wrapper { display: block; }
  <?php endif; ?>
</style>
<?php
  $apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
  $this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
  $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitevideo/externals/styles/style_sitevideo.css');

  $coreSetting = Engine_Api::_()->getApi('settings', 'core');

  /* Include the common user-end field switching javascript */
  echo $this->partial( '_jsSwitch.tpl', 'fields', array(
  //'topLevelId' => (int) @$this->topLevelId,
  //'topLevelValue' => (int) @$this->topLevelValue
  ) );
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<div class="o_hidden seao_add_video_lightbox_header">
  <div class="fleft">
    <h3><?php echo $this->translate('Post New Video') ?></h3>
  </div>
  <div class="fright txt_right">
      <?php if (Engine_Api::_()->sitevideo()->openPostNewVideosInLightbox()): ?>
        <?php if ($this->channel): ?>
          <a class="bold" name="cancel" id="cancel" type="button" href="<?php echo $this->channel->getHref(); ?>" onclick="parent.Smoothbox.instance == false ? (parent.SmoothboxSEAO.active == false ? history.back() : parent.SmoothboxSEAO.close()) : parent.Smoothbox.close();"></a>
        <?php else: ?>
          <a class="bold" name="cancel" id="cancel" type="button" href="javascript:void(0)" onclick="parent.Smoothbox.instance == false ? (parent.SmoothboxSEAO.active == false ? history.back() : parent.SmoothboxSEAO.close()) : parent.Smoothbox.close();"></a> 
        <?php endif; ?>
      <?php else: ?>
        <a class="bold" name="cancel" id="cancel" type="button" href="javascript:void(0)" onclick="parent.Smoothbox.instance == false ? (parent.SmoothboxSEAO.active == false ? history.back() : parent.SmoothboxSEAO.close()) : parent.Smoothbox.close();"></a>
      <?php endif; ?>
  </div>
</div>
<div class="layout_middle">
  <div class="sitevideo_add_video_content" id="sitevideo_add_video_content">
    <?php echo $this->form->render($this); ?>
    <div id="video_upload_form_right">
      <div class="form-elements" id="video_upload_form_right_content"></div>
    </div>
  </div>
</div>

<script type="text/javascript">

  var allowedSources_level = '<?php echo json_encode(Engine_Api::_()->getDbtable("permissions", "authorization")->getAllowed("video", Engine_Api::_()->user()->getViewer()->level_id, "source")) ?>';
  var youtubeKey = '<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting("sitevideo.youtube.apikey", Engine_Api::_()->getApi('settings', 'core')->getSetting("video.youtube.apikey")) ?>';
  if(!youtubeKey && !allowedSources_level.includes("6")) {
    scriptJquery('#form-upload').find('#type-iframely').parent().css('display','none');
  }

  setTimeout(function () {

    scriptJquery(document).ready(function () {

      if ( scriptJquery('#sitevideo_location').length > 0 && (('<?php echo !$coreSetting->getSetting('seaocore.locationspecific', 0); ?>') || ('<?php echo $coreSetting->getSetting('seaocore.locationspecific', 0); ?>' && '<?php echo !$coreSetting->getSetting('seaocore.locationspecificcontent', 0); ?>')) ) {

        if (typeof google != 'undefined') {

          var autocomplete = new google.maps.places.Autocomplete(document.getElementById('sitevideo_location'));
          google.maps.event.addListener(autocomplete, 'place_changed', function () {
            var place = autocomplete.getPlace();
            if (!place.geometry) {
              return;
            }

            var address = '', country = '', state = '', zip_code = '', city = '';
            var data = {};
            if (place.address_components) {
              var len_add = place.address_components.length;
              for (var i = 0; i < len_add; i++) {
                var types_location = place.address_components[i]['types'][0];
                if (types_location === 'country') {
                  country = place.address_components[i]['long_name'];
                } else if (types_location === 'administrative_area_level_1') {
                  state = place.address_components[i]['long_name'];
                } else if (types_location === 'administrative_area_level_2') {
                  city = place.address_components[i]['long_name'];
                } else if (types_location === 'zip_code') {
                  zip_code = place.address_components[i]['long_name'];
                } else if (types_location === 'street_address') {
                  if (address === '')
                    address = place.address_components[i]['long_name'];
                  else
                    address = address + ',' + place.address_components[i]['long_name'];
                } else if (types_location === 'locality') {
                  if (address === '')
                    address = place.address_components[i]['long_name'];
                  else
                    address = address + ',' + place.address_components[i]['long_name'];
                } else if (types_location === 'route') {
                  if (address === '')
                    address = place.address_components[i]['long_name'];
                  else
                    address = address + ',' + place.address_components[i]['long_name'];
                } else if (types_location === 'sublocality') {
                  if (address === '')
                    address = place.address_components[i]['long_name'];
                  else
                    address = address + ',' + place.address_components[i]['long_name'];
                }
              }
            }
            var locationParams = '{"location" :"' + document.getElementById('sitevideo_location').value + '","latitude" :"' + place.geometry.location.lat() + '","longitude":"' + place.geometry.location.lng() + '","formatted_address":"' + place.formatted_address + '","address":"' + address + '","country":"' + country + '","state":"' + state + '","zip_code":"' + zip_code + '","city":"' + city + '"}';
            data.name = place.name;
            data.google_id = place.id;
            data.latitude = place.geometry.location.lat();
            data.longitude = place.geometry.location.lng();
            data.vicinity = (place.vicinity) ? place.vicinity : place.formatted_address;
            data.icon = place.icon;
            data.types = place.types.join(',');
            data.prefixadd = data.types.indexOf('establishment') > -1 ? en4.core.language.translate('at') : en4.core.language.translate('in');
            data.resource_guid = 0;
            data.type = 'place';
            data.reference = place.reference;
            dataHashStr = Object.keys(data).map(function(k) {
              return encodeURIComponent(k) + '=' + encodeURIComponent(data[k])
            }).join('&');
            document.getElementById('dataParams').value = dataHashStr;
            document.getElementById('locationParams').value = locationParams;
          });
        }

      }

      var tagsUrl = '<?php echo $this->url(array("controller" => "tag", "action" => "suggest"), "default", true) ?>';
      var validationUrl = '<?php echo $this->url(array("action" => "validation"), "sitevideo_video_general", true) ?>';
      var validationErrorMessage = "<?php echo $this->string()->escapeJavascript($this->translate("
      We could not find a video there - please check the URL and try again.If you are sure that the URL is valid, please click % s to continue.", " < a href = 'javascript:void(0);' onclick = 'javascript:ignoreValidation();' > " . $this->translate("here") . " < /a>")); ?>";
      var checkingUrlMessage = '<?php echo $this->string()->escapeJavascript($this->translate("Checking URL...")) ?>';
      

      var current_code;
      var ignoreValidation = window.ignoreValidation = function () {
        scriptJquery('#upload-wrapper').css('display','block');
        scriptJquery('#upload').css('display','block');
        scriptJquery('#validation').css('display','none');
        scriptJquery('#code').val(current_code);
        scriptJquery('#ignore').val( true );
      };

      var updateTextFields = window.updateTextFields = function (value) {

        val = value;
        var video_element = scriptJquery("#type-" + value);
        var url_element = scriptJquery("#url-wrapper");
        var thumbnail_element = scriptJquery("#thumbnail-wrapper");
        var file_element = scriptJquery("#file-wrapper");
        scriptJquery('#url').next().attr('text', '<?php echo $this->string()->escapeJavascript($this->translate('Paste the web address of the video here.')) ; ?>');
        var submit_element = scriptJquery("#upload-wrapper");
        if (scriptJquery('#validation').length)
          scriptJquery('#validation').css('display','none');
        // clear url if input field on change
        scriptJquery('#code').val("");
        submit_element.css('display','none');
        url_element.css('display','none');
        file_element.css('display','none');
        if ( video_element.length == 0 ) { return; }
        // If video source is empty
        if (video_element.val() == 0) {
          scriptJquery('#url').val("");
          file_element.css('display','none');
          url_element.css('display','none');
          if (thumbnail_element)
          thumbnail_element.css('display','none');
          return;
        } else if (scriptJquery('#code').val() && scriptJquery('#url').val()) {
          scriptJquery('#type-wrapper').css('display','none');
          file_element.css('display','none');
          if (thumbnail_element)
          thumbnail_element.css('display','none');
          scriptJquery('#upload-wrapper').css('display','block');
          return;
        } else if (video_element.val() == 'youtube' || video_element.val() == 'vimeo' || video_element.val() == 'dailymotion' || video_element.val() == 'iframely') {
          // If video source is youtube or vimeo
          scriptJquery('#url').val("");
          scriptJquery('#code').val("");
          file_element.css('display','none');
          url_element.css('display','block');
          if (thumbnail_element)
          thumbnail_element.css('display','none');
          scriptJquery('#url').css('display','block');
          scriptJquery('#url').next().css('display','block');
          return;
        } else if (video_element.val() == 'embedcode') {
          scriptJquery('#url').next().attr('text', 'Paste the iframe embed code of the video here.');
          scriptJquery('#url').val("");
          scriptJquery('#code').val("");
          file_element.css('display','none');
          url_element.css('display','block');
          scriptJquery('#url').css('display','block');
          scriptJquery('#url').next().css('display','block');
          return;
        } else if (video_element.val() == 'upload') {
          // If video source is from computer
          scriptJquery('#url').val("");
          scriptJquery('#code').val("");
          file_element.css('display','block');
          url_element.css('display','none');
          if (thumbnail_element)
          thumbnail_element.css('display','none');
          return;
         } else if (video_element.val() == 'stream') {
          // If video source is from computer
          scriptJquery('#url').val("");
          scriptJquery('#code').val("");
          file_element.css('display','none');
          url_element.css('display','none');
          if (thumbnail_element)
          thumbnail_element.css('display','none');
          return;
        } else if (scriptJquery('#id').val()) {
          // if there is video_id that means this form is returned from uploading 
          // because some other required field
          scriptJquery('#type-wrapper').css('display','none');
          file_element.css('display','none');
          if (thumbnail_element)
          thumbnail_element.css('display','none');
          scriptJquery('#upload-wrapper').css('display','block');
          return;
        }
      };

      var video = window.video = {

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

        attach: function () {
          var bind = this;
          scriptJquery('#url').on('keyup', function () {
            bind.monitorLastActivity = (new Date).valueOf();
          });

          var e = jQuery('<p>', { id: 'validation',  class: 'description',  css : { 'display' : 'none' } }).html('test').appendTo( scriptJquery("#url-element") );
          var body = scriptJquery('#url');
          var lastBody = '';
          var lastMatch = '';

          setInterval( function() {
            var val;
            // get list of radio buttons with specified name
            if (document.getElementById('form-upload')) {
              var radios = document.getElementById('form-upload').elements['type'];
              // loop through list of radio buttons
              for (var i = 0, len = radios.length; i < len; i++) {
                if (radios[i].checked) { // radio checked?
                  val = radios[i].value; // if so, hold its value in val
                  break; // and break out of for loop
                }
              }
            }
            var video_element = scriptJquery('#type-' + val);
            // Ignore if no change or url matches
            if (body.val() == lastBody || bind.currentUrl) {
              return;
            }
            // Ignore if delay not met yet
            if ((new Date).valueOf() < bind.monitorLastActivity + bind.monitorDelay) {
              return;
            }
            // Check for link
            if (video_element.val() == 'embedcode') {
              var m = body.val().match(/(https?:\/\/|\/\/)([-\w\.]+)+(:\d+)?(\/([-#:\w/_\.]*(\?\S+)?)?)?/);
            } else {
              var m = body.val().match(/https?:\/\/([-\w\.]+)+(:\d+)?(\/([-#:\w/_\.]*(\?\S+)?)?)?/);
            }

            if(video_element.val() == 'youtube' && !youtubeKey) {
              video_element.val('iframely');
            }

            if ($type(m) && $type(m[0]) && lastMatch != m[0]) {
              if (video_element.val() == 'youtube') {
                video.youtube(body.val());
              } else if (video_element.val() == 'vimeo') {
                video.vimeo(body.val());
              } else if (video_element.val() == 'dailymotion') {
                video.dailymotion(body.val());
              } else if (video_element.val() == 'iframely') {
                video.iframely(body.val());
              } else {
                video.embed(body.val());
              }
            }
            lastBody = body.val();
          } ,250);
        },

        youtube: function (url) {
          // extract v from url
          var myURI = new URL(url)
          var youtube_code = myURI.searchParams.get('v');
          if ( !youtube_code || youtube_code === undefined) {
            // if(myURI.hostname == 'youtu.be' || myURI.hostname == 'youtube') {
              let myURILength = myURI.pathname.split('/').length;
              youtube_code = myURI.pathname.split('/')[myURILength - 1];
            // } else {
            //   scriptJquery('#upload-wrapper').css('display','none');
            //   return;
            // }
          }
          scriptJquery.ajax({
            'url': validationUrl,
            'data': { 'format': 'html', 'ajax': true, 'code': youtube_code, 'type': 'youtube' },
            'beforeSend': function () {
              scriptJquery('#validation').css('display','block');
              scriptJquery('#validation').html(checkingUrlMessage);
              scriptJquery('#upload-wrapper').css('display','none');
            },
            'success': function (responseHTML) {
              scriptJquery('#dump_data_storage_here').html(responseHTML)
              if (valid) {
                scriptJquery('#upload-wrapper').css('display','block');
                scriptJquery('#upload').css('display','block');
                scriptJquery('#validation').css('display','none');
                scriptJquery('#code').val(youtube_code);
                if (scriptJquery('#sitevideo_add_video_content').find('#videotitle').val() == '')
                  scriptJquery('#sitevideo_add_video_content').find('#title').val(informationVideoContent.title);
                if (scriptJquery('#sitevideo_add_video_content').find('#videodescription').val(''))
                  scriptJquery('#sitevideo_add_video_content').find('#description').val(informationVideoContent.description);
              } else {
                scriptJquery('#upload-wrapper').css('display','none');
                current_code = youtube_code;
                scriptJquery('#validation').html(validationErrorMessage);
              }
            }
          })
        },
        vimeo: function (url) {
          var myURI = new URL(url)
          let myURILength = myURI.pathname.split('/').length;
          var vimeo_code = myURI.pathname.split('/')[myURILength - 1];

          if (vimeo_code.length > 0) {
            scriptJquery.ajax({
              'url': validationUrl,
              'data': { 'format': 'html', 'ajax': true, 'code': vimeo_code, 'type': 'vimeo' },
              'beforeSend': function () {
                scriptJquery('#validation').css('display','block');
                scriptJquery('#validation').html( checkingUrlMessage );
                scriptJquery('#upload-wrapper').css('display','none');
              },
              'success': function (responseHTML) {
                scriptJquery('#dump_data_storage_here').html(responseHTML)
                if (valid) {
                  scriptJquery('#upload-wrapper').css('display','block');
                  scriptJquery('#upload').css('display','block');
                  scriptJquery('#validation').css('display','none');
                  scriptJquery('#code').val(vimeo_code);
                  if (scriptJquery('#sitevideo_add_video_content').find('#videotitle').val() == '')
                    scriptJquery('#sitevideo_add_video_content').find('#title').val(informationVideoContent.title);
                  if (scriptJquery('#sitevideo_add_video_content').find('#videodescription').val() == '')
                    scriptJquery('#sitevideo_add_video_content').find('#description').val(informationVideoContent.description);
                } else {
                  scriptJquery('#upload-wrapper').css('display','none');
                  current_code = vimeo_code;
                  scriptJquery('#validation').html(validationErrorMessage);
                }
              }
            });
          }
        },
        dailymotion: function (url) {
          var myURI = new URL(url);
          let myURILength = myURI.pathname.split('/').length;
          var dailymotion_code = myURI.pathname.split('/')[myURILength - 1];

          //Here url will be used to validate the correctness of url
          if (dailymotion_code.length > 0) {
            scriptJquery.ajax({
              'url': validationUrl,
              'data': { 'format': 'html', 'ajax': true, 'code': dailymotion_code, 'type': 'dailymotion' },
              'beforeSend': function () {
                scriptJquery('#validation').css('display','block');
                scriptJquery('#validation').html(checkingUrlMessage);
                scriptJquery('#upload-wrapper').css('display','none');
              },
              'success': function (responseHTML) {
                scriptJquery('#dump_data_storage_here').html(responseHTML)
                if (valid) {
                  scriptJquery('#upload-wrapper').css('display','block');
                  scriptJquery('#upload').css('display','block');
                  scriptJquery('#validation').css('display','none');
                  scriptJquery('#code').val(dailymotion_code);
                  if (scriptJquery('#sitevideo_add_video_content').find('#videotitle').val() == '')
                    scriptJquery('#sitevideo_add_video_content').find('#title').val(informationVideoContent.title);
                  if (scriptJquery('#sitevideo_add_video_content').find('#videodescription').val() == '')
                    scriptJquery('#sitevideo_add_video_content').find('#description').val(informationVideoContent.description);
                } else {
                  scriptJquery('#upload-wrapper').css('display','none');
                  current_code = dailymotion_code;
                  scriptJquery('#validation').html(validationErrorMessage);
                }
              }
            });
          }
        },
        instagram: function (url) {
          var myURI = new URL(url)
          var instagram_code = myURI.pathname;
          if (instagram_code.length > 0) {
            scriptJquery.ajax({
              'url': validationUrl,
              'data': { 'format': 'html', 'ajax': true, 'code': instagram_code, 'scheme': myURI.scheme, 'host': myURI.host, 'type': 'instagram' },
              'beforeSend': function () {
                scriptJquery('#validation').css('display','block');
                scriptJquery('#validation').html(checkingUrlMessage);
                scriptJquery('#upload-wrapper').css('display','none');
              },
              'success': function (responseHTML) {
                scriptJquery('#dump_data_storage_here').html(responseHTML)
                if (valid) {
                  scriptJquery('#upload-wrapper').css('display','block');
                  scriptJquery('#upload').css('display','block');
                  scriptJquery('#validation').css('display','none');
                  scriptJquery('#code').val(url);
                  if (scriptJquery('#sitevideo_add_video_content').find('#videotitle').val() == '')
                    scriptJquery('#sitevideo_add_video_content').find('#title').val(informationVideoContent.title);
                  if (scriptJquery('#sitevideo_add_video_content').find('#videodescription').val() == '')
                    scriptJquery('#sitevideo_add_video_content').find('#description').val(informationVideoContent.description);
                } else {
                  scriptJquery('#upload-wrapper').css('display','none');
                  current_code = instagram_code;
                  scriptJquery('#validation').html(validationErrorMessage);
                }
              }
            });
          }
        },
        twitter: function (url) {
          var myURI = new URL(url);
          let myURILength = myURI.pathname.split('/').length;
          var twitter_code = myURI.pathname.split('/')[myURILength - 1];

          if (twitter_code.length > 0) {
            scriptJquery.ajax({
              'url': validationUrl,
              'data': { 'format': 'html', 'ajax': true, 'code': twitter_code, 'type': 'twitter' },
              'beforeSend': function () {
                scriptJquery('#validation').css('display','block');
                scriptJquery('#validation').html(checkingUrlMessage);
                scriptJquery('#upload-wrapper').css('display','none');
              },
              'success': function (responseHTML) {

                scriptJquery('#dump_data_storage_here').html(responseHTML)
                if (valid) {
                  scriptJquery('#upload-wrapper').css('display','block');
                  scriptJquery('#upload').css('display','block');
                  scriptJquery('#validation').css('display','none');
                  scriptJquery('#code').val(twitter_code);
                  if( scriptJquery('#thumbnail-wrapper').length ) {
                  scriptJquery('#thumbnail-wrapper').css('display','block');
                  }
                  if ( scriptJquery('#thumbnail-label').length > 0 ) {
                    scriptJquery('#thumbnail-label').children()[0].style.display = 'block';
                  }
                  scriptJquery('#thumbnail').css('display','block');
                  scriptJquery('#thumbnail').next().css('display','block');
                } else {
                  scriptJquery('#upload-wrapper').css('display','none');
                  current_code = twitter_code;
                  scriptJquery('#validation').html(validationErrorMessage);
                }
              }
            });
          }
        },
        embed: function (embedCode) {
          scriptJquery('#validation').css('display','block');
          scriptJquery('#validation').html(checkingUrlMessage);
          scriptJquery('#upload-wrapper').css('display','none');
          if( scriptJquery('#thumbnail-wrapper').length ) {
            scriptJquery('#thumbnail-wrapper').css('display','none');
          }
          scriptJquery('#iframe').html(embedCode);
          iframeDiv = document.getElementById("iframe").children;
          iframeObj = null;
          bool = false;
          src = '';
          tp = "";
          if (scriptJquery("#iframe").find('IFRAME').length >= 1) {
            src = scriptJquery("#iframe").find('IFRAME')[0].src;
            tp = 'IFRAME';
          } else if (scriptJquery("#iframe").children('BLOCKQUOTE').length >= 1) {
            src = scriptJquery("#iframe").children('BLOCKQUOTE').find('a').last()[0].href;
            tp = 'BLOCKQUOTE';
          } else if (scriptJquery("#iframe").children('A').length >= 1) {
            src = scriptJquery("#iframe").children('A')[0].href;
            tp = 'A';
          } 
          // else {
          //   if (typeof embedCode == 'string') {
          //     src = embedCode
          //   }
          // }

          if (src != '') {
            src.match(/(http:|https:|)\/\/(player.|www.|in.)?(pinterest\.com|instagram\.com|twitter\.com|dailymotion\.com|vimeo\.com|youtu(be\.com|\.be|be\.googleapis\.com))\/(video\/|embed\/|watch\?v=|v\/)?([A-Za-z0-9._%-]*)(\&\S+)?/);
            var allowYoutube = '<?php echo !!($this->settings('sitevideo.youtube.apikey', $this->settings('video.youtube.apikey'))); ?>';
            if (RegExp.$3.indexOf('youtu') > -1 && allowYoutube) {
              video.youtube(src);
              scriptJquery('#vtype').val("youtube");
            } else if (RegExp.$3.indexOf('vimeo') > -1) {
              scriptJquery('#vtype').val("vimeo");
              video.vimeo(src);
            } else if (RegExp.$3.indexOf('dailymotion') > -1) {
              scriptJquery('#vtype').val("dailymotion");
              video.dailymotion(src);
            } else if (RegExp.$3.indexOf('instagram') > -1) {
              scriptJquery('#vtype').val("instagram");
              video.instagram(src);
            } else if (RegExp.$3.indexOf('twitter') > -1) {
              scriptJquery('#vtype').val("twitter");
              video.twitter(src);
            } else if (RegExp.$3.indexOf('pinterest') > -1) {
              scriptJquery('#vtype').val("pinterest");
              if( scriptJquery('#thumbnail-wrapper') ) {
                scriptJquery('#thumbnail-wrapper').css('display','block');
              }
              if ( scriptJquery('#thumbnail-label').length > 0 ) {
                scriptJquery('#thumbnail-label').children()[0].style.display = 'block';
              }
              scriptJquery('#thumbnail').css('display','block');
              scriptJquery('#thumbnail').next().css('display','block');
              scriptJquery('#code').val(src);
              scriptJquery('#upload-wrapper').css('display','block');
              scriptJquery('#upload').css('display','block');
              scriptJquery('#validation').css('display','none');
            } else if (tp != 'A') {
              if( scriptJquery('#thumbnail-wrapper').length ) {
                scriptJquery('#thumbnail-wrapper').css('display','block');
              }
              if ( scriptJquery('#thumbnail-label').length > 0 ) {
                scriptJquery('#thumbnail-label').children()[0].style.display = 'block';
              }
              scriptJquery('#thumbnail').css('display','block');
              scriptJquery('#thumbnail').next().css('display','block');
              scriptJquery('#code').val(src);
              scriptJquery('#upload-wrapper').css('display','block');
              scriptJquery('#upload').css('display','block');
              scriptJquery('#validation').css('display','none');
            }
          }
        },
        iframely: function (url) {
          scriptJquery.ajax({
            'url': validationUrl,
            'data': { 'ajax': true, 'code': url, 'type': 'iframely' },
            beforeSend: function () {
              scriptJquery('#validation').css('display','block');
              scriptJquery('#validation').html( checkingUrlMessage );
              scriptJquery('#upload-wrapper').css('display','none');
            },
            success: function (responseHTML) {
              scriptJquery('#dump_data_storage_here').html(responseHTML)
              if (valid) {
                scriptJquery('#upload-wrapper').css('display','block');
                scriptJquery('#upload').css('display','block');
                scriptJquery('#validation').css('display','none');
                scriptJquery('#code').val(informationVideoContent.code);
                if (scriptJquery('#sitevideo_add_video_content').find('#videotitle').val() == '')
                  scriptJquery('#sitevideo_add_video_content').find('#title').val(informationVideoContent.title);
                if (scriptJquery('#sitevideo_add_video_content').find('#videodescription').val() == '')
                  scriptJquery('#sitevideo_add_video_content').find('#description').val(informationVideoContent.description);
                scriptJquery('#validation').val("none");
              } else {
                scriptJquery('#upload-wrapper').css('display','none');
                scriptJquery('#validation').html(validationErrorMessage);
                scriptJquery('#code').val('');
              }
            }
          });
        }
      };
      var type = '<?php echo Zend_Controller_Front::getInstance()->getRequest()->getParam('type', null); ?>';
      if (type) {
        updateTextFields(type);
        scriptJquery('#type-' + type).prop('checked',true);
      } else {
        updateTextFields();
      }
      video.attach();
    });
  }, 1000);

  if (<?php echo empty($coreSetting->getSetting('sitevideo.tags.enabled', 1))? 0 : $coreSetting->getSetting('sitevideo.tags.enabled', 1) ?>) {
    
    en4.core.runonce.add(function () {
      if(document.getElementById('tags')) {
        var contentAutocomplete_tag = scriptJquery('#tags').selectize({
          valueField: 'label',
          labelField: 'label',
          searchField: 'label',
          create: true,
          render: {
            option: function(item, escape) {
              if (typeof item.label != 'undefined') {
                return `<div class="autocompleter-choices1">
                  <span class="autocompleter-choice1">${item.label}</span>
                </div>`;
              }
            }
          },
          load: function(query, callback) {
            if (!query.length) return callback();
            scriptJquery.ajax({
              // url: '<?php echo $this->url(array('module' => 'seaocore', 'controller' => 'index', 'action' => 'tag - suggest', 'resourceType' => 'sitevideo_channel'), 'default', true) ?>',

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
        scriptJquery(contentAutocomplete_tag).on('change', function(e) {
          document.getElementById('tags').value = this.value;
        });
      }
    });
    // scriptJquery(contentAutocomplete_tag).on('change', function(e) {
    //   document.getElementById('tags').value = this.value;
    // });
    
  }

  var getProfileType = function (category_id) {
    var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()-> getDbtable('videoCategories', 'sitevideo')->getMapping(array('category_id', 'profile_type'))); ?> ;
    for (i = 0; i < mapping.length; i++) {
      if (mapping[i].category_id == category_id)
        return mapping[i].profile_type;
    }
    return 0;
  }
  en4.core.runonce.add(function () {
    var defaultProfileId = '<?php echo '0_0_' . $this->defaultProfileId ?>' + '-wrapper';
    if ($type(document.getElementById(defaultProfileId)) && typeof document.getElementById(defaultProfileId) != 'undefined') {
      jQuery( '#' + defaultProfileId ).css('display', 'none');
    }
  });
</script>

<script type="text/javascript">

  var rightWrapperItems = [ "type", "url", "file", "thumbnail", "upload" ];
  jQuery(document).ready(function () {
    if ( dropzoneVideoFileEleAccessVar && typeof dropzoneVideoFileEleAccessVar == 'object' ) {
      <?php //video upload object ?>
    }
  });
  setTimeout(function () {
    scriptJquery('#sitevideo_add_video_content').find('#form-upload')[0].firstChild.id = "video_upload_form_left";
    scriptJquery('#video_upload_form_right').appendTo(scriptJquery('#sitevideo_add_video_content').find('#form-upload'));
    injectInRightWrapper(rightWrapperItems);
  }, 100);
  function injectInRightWrapper(items) {
    items.forEach( function(value) {
      var el = scriptJquery('#sitevideo_add_video_content').find('#form-upload').find( '#'+value+'-wrapper' );
      if (el) el.appendTo(scriptJquery('#video_upload_form_right_content'));
    });
  }

  function setHiddenVideoTitle() {
    scriptJquery('#sitevideo_add_video_content').find('#videotitle').val(scriptJquery('#sitevideo_add_video_content').find('#title').val());
  }

  function setHiddenVideoDescription() {
    scriptJquery('#sitevideo_add_video_content').find('#videodescription').val(scriptJquery('#sitevideo_add_video_content').find('#description').val());
  }
</script>

<div id="iframe" style="display:none;"></div>

<div id="dump_data_storage_here" style="display:none;"></div>
