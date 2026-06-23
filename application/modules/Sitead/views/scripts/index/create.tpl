<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<?php include_once APPLICATION_PATH . '/application/modules/Sitead/views/scripts/_partialCreate.tpl'; ?>
<?php if($this->limitreached == 1 ) : ?>

<?php $ctaCategories = Engine_Api::_()->getDbtable('categories', 'sitead')->getCategoriesAssoc(); ?>

<style type="text/css">
#create_feature-wrapper,
#cads_url-wrapper
{
  overflow:visible;
  margin-top:20px;
}
#create_feature-wrapper .form-element a,
#cads_url-wrapper .form-element a
{
  margin-bottom:10px;
  float:left;
}
</style>

<script type="text/javascript">
// Function: Default when page refresh then 'page url options' should be on form. 
window.addEventListener('DOMContentLoaded', function() {
  var ad_format = '<?php echo $this->ads_format ?>';
  var checkSlide = <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('ad.slide.limit', 2) ?>;
  document.getElementById('sitead_display_1').style.display = 'block';
  document.getElementById('overlay-wrapper').style.display = 'none';
  document.getElementById('ads_1-enable').value = 1;
  if(ad_format == 'carousel') {
    document.getElementById('ads_2-enable').value = 1;
    document.getElementById('overlay-wrapper').style.display = 'block';
     if(checkSlide == 2)
    scriptJquery('#button_add').hide();
  } 

  document.getElementById('continue_title').addEventListener('click', function(){ 
   var flage = checkValidationCampaign();

   if(!flage)
    return flage;
  var tempid = document.getElementById('temp_campaign_id').value;
  var tempname = document.getElementById('temp_campaign_name').value;
  document.getElementById('campaign_name').value = tempname;
  document.getElementById('campaign_id').value = tempid;
  document.getElementById('campaign_id-wrapper').style.display = 'none';
  document.getElementById('campaigindiv').style.display='none';
  if(document.getElementById('cmd_ad_type').value == 'boost') { 
    document.getElementById('feeddiv').style.display = 'block';
    return;
  };
  document.getElementById('createaddiv').style.display='block';
});

scriptJquery('.profile-select').on('click',function() {
  scriptJquery('.profile-select').removeClass('selected');
    scriptJquery(this).addClass('selected');
});
  profileFields('<?php echo  $this->profileSelect_id ?>');
   <?php if($this->noProfile) : ?>
     scriptJquery('#field_profile').hide();
   <?php endif; ?>

  <?php if($this->showTargetingTitle == 0) : ?>
    document.getElementById('ad_heading_targeting-wrapper').style.display = 'none';
  <?php endif ?>

  document.getElementById('continue_review').addEventListener("click", function(e){

    var flage = true;
    if(document.getElementById('cmd_ad_type').value != 'boost')
      var flage = checkValidation();
    if (document.getElementById('cads_end_date-date').value == "" && !document.getElementById("enable_end_date").checked )
    {
      if(!document.getElementById('validation_cads_end_date-element')){
        var div_cads_end_date = document.getElementById("cads_end_date-element");
        var myElement = document.createElement("p");
        myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("End Date not selected.")) ?>';
        myElement.setAttribute("class", "error");
        myElement.id = "validation_cads_end_date-element";
        div_cads_end_date.appendChild(myElement);
      }
      flage=false;
    }

    if(document.getElementById('cmd_ad_format').value == 'carousel'){
      if(document.getElementById('show_card').checked) {
        if(document.getElementById('card_title').value == "") {
          if(!document.getElementById('validation_card_title-element')){
            var div_card_title = document.getElementById("card_title-element");
            var myElement = document.createElement("p");
            myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("Please add Card display Link.")) ?>';
            myElement.setAttribute("class", "error");
            myElement.id = "validation_card_title-element";
            div_card_title.appendChild(myElement);
          }
          flage=false;
        }

        if( !isUrl(document.getElementById('card_url').value)) {
         if(!document.getElementById('validation_card_url-element')){
          var div_card_url = document.getElementById("card_url-element");
          var myElement = document.createElement("p");
          myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("Card Link URL must be a valid page")) ?>';
          myElement.setAttribute("class", "error");
          myElement.id = "validation_card_url-element";
          div_card_url.appendChild(myElement);
        }
        flage=false;
      }

      if(document.getElementById('Filedata_10').files.length == 0) {
        if(!document.getElementById('validation_Filedata_10')){
          var div_cads_url = document.getElementById('Filedata_10').parentNode;
          var myElement = document.createElement("p");
          myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please choose a card image for ad.')); ?>';  
          myElement.setAttribute("class", "error");
          myElement.id = "validation_Filedata_10";
          div_cads_url.appendChild(myElement);
        }
        flage=false;
      }
    }
  }
  if(!flage) {
    if(document.getElementById('cmd_ad_format').value == 'carousel') {
      alert('Please check all the required fields in enabled slides.');
    }
    return flage;
  }
  document.getElementById('wholeform').submit();
});

  document.getElementById('web_name').addEventListener('keyup', function() {
    if(document.getElementById('validation_web_name')){
      document.getElementById("web_name-element").removeChild(document.getElementById('validation_web_name'));
    }
    if( this.value != '' ){
      body = this.value;
    }
    else{
      body =  '<?php echo $this->string()->escapeJavascript($this->translate("Ad Name")) ?>';
    }
    document.getElementById('ad_name').innerHTML = body;
  });

  document.getElementById('web_url').addEventListener('keyup', function() {
    if(document.getElementById('validation_web_url')){
      document.getElementById("web_url-element").removeChild(document.getElementById('validation_web_url'));
    }
  });

  scriptJquery('.ads_url').on('keyup', function(){
   var id = this.id;
   if(document.getElementById('validation_' + id)){
    this.parentNode.removeChild(document.getElementById('validation_' + id));
  }
});

  scriptJquery('.ads_name').on('keyup', function(){
   var title = '';
   var id = (this).id;
   if(document.getElementById('validation_' + id)){
    (this).parentNode.removeChild(document.getElementById('validation_' + id));
  }
  var res = id.split('-');
  var num = res[0];
  var path = num.split('_')[1];
  if(document.getElementById(num + '-enable').value == 1) {
   if( (this).value != '' ){
    title = (this).value;
    var maxSizeTitle= <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('ad.char.title', 25); ?>;
    if(title.length>maxSizeTitle)
      { title = title.substring(0,maxSizeTitle);
       (this).value=title.substring(0,maxSizeTitle);
     }
     document.getElementById('ad_title_' + path).innerHTML = '<a href="javascript:void(0);" >'+title +'</a>';
   }
   else
   { 
     document.getElementById('ad_title_' + path).innerHTML = title = '<a href="javascript:void(0);" >'+'<?php echo $this->string()->escapeJavascript($this->translate("Ad Title")) ?>'+'</a>';
   }
 }
});

  scriptJquery('.ads_desc').on('keyup', function(){
   var body = ''; 
   var id = (this).id;
   if(document.getElementById('validation_' + id)){
    (this).parentNode.removeChild(document.getElementById('validation_' + id));
  }
  var res = id.split('-');
  var num = res[0];
  var path = num.split('_')[1];
  if(document.getElementById(num + '-enable').value == 1) {
   if( (this).value != '' ){
    body = (this).value;
    var maxSize= <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('ad.char.body', 135); ?>;
    if(body.length>maxSize)
      { body = body.substring(0,maxSize);
       (this).value=body.substring(0,maxSize);
     }
     document.getElementById('ad_body_' + path).innerHTML = body;
   }
   else { 
     document.getElementById('ad_body_' + path).innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("Description")) ?>';
   }
 }
});
  if($m("enable_end_date").checked)
        enableEndDate();

  document.getElementById('enable_end_date').addEventListener('click', function() {
     enableEndDate();
  });

  function checkValidationCampaign() {
    var validationFlage=0;
    var adcampaign = document.getElementById("temp_campaign_id");
    var namewrapper = document.getElementById("temp_campaign_id-wrapper");
    var name = document.getElementById("temp_campaign_name");

    if (adcampaign.value == 0 && name.value=='')
    {
      if(!document.getElementById('validation_temp_campaign_name')){
        var div_campaign_name = document.getElementById("temp_campaign_name-element");
        var myElement = document.createElement("p");
        myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("Please enter a campaign name.")) ?>';
        myElement.setAttribute('class', "error");
        myElement.id = "validation_temp_campaign_name";
        div_campaign_name.appendChild(myElement);
      }
      validationFlage=1;
    }
    if(validationFlage==1){
      return false;
    }
    return true;
  }

  function checkValidation(){

    var validationFlage=0;
    var adcampaign = document.getElementById("campaign_id");
    var namewrapper = document.getElementById("campaign_name-wrapper");
    var name = document.getElementById("campaign_name");
    var titlefields = scriptJquery(".ads_name");
    var urlfields = scriptJquery(".ads_url");
    var descfields = scriptJquery(".ads_desc");
    var imgfields = scriptJquery(".ads_file");

  if (adcampaign.value == 0 && name.value=='') {
      if(!document.getElementById('validation_campaign_name')){
        var div_campaign_name = document.getElementById("campaign_name-element");
        var myElement = document.createElement("p");
        myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("Please enter a campaign name.")) ?>';
        myElement.setAttribute("class", "error");
        myElement.id = "validation_campaign_name";
        div_campaign_name.appendChild(myElement);
      }
      validationFlage=1;
    }

  if(document.getElementById('cmd_ad_type').value == 'content' || document.getElementById('cmd_ad_type').value == 'page') {
    if(document.getElementById('create_feature').value == 0) {
    if(!document.getElementById('validation_title')) {
      document.getElementById('create_feature-label').style.display = 'inline-block';
      var div_cads_body = document.getElementById("create_feature-element");
      var myElement = document.createElement("p");
      myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Please select the content type you want to advertise.")); ?>";
      myElement.setAttribute("class", "error");
      myElement.id = "validation_title";
      div_cads_body.appendChild(myElement);
      }
    }

    if(document.getElementById('title').value == 0) {
    if(!document.getElementById('validation_subtitle')) {
      document.getElementById('title-label').style.display = 'inline-block';
         var div_cads_body = document.getElementById("title-element");
         var myElement = document.createElement("p");
            myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Please select the content you want to advertise.")); ?>";
          myElement.setAttribute("class", "error");
          myElement.id = "validation_subtitle";
          div_cads_body.appendChild(myElement);
      }
    }
  }

  if(document.getElementById('web_name').value == '') {
     if(!document.getElementById('validation_web_name')){
      var div_cads_url = document.getElementById("web_name-element");
      var myElement = document.createElement("p");
      myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please enter a ad name.')); ?>';    myElement.setAttribute("class", "error");
      myElement.id = "validation_web_name";
      div_cads_url.appendChild(myElement);
    }
    validationFlage=1;
  }

if (document.getElementById('content_page').value == 0) {
  if(document.getElementById('web_icon').files.length == 0){
   if(!document.getElementById('validation_web_icon')){
    var div_cads_url = document.getElementById('web_icon').parentNode;
    var myElement = document.createElement("p");
    myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please choose a website icon for ad.')); ?>';  
    myElement.setAttribute("class", "error");
    myElement.id = "validation_web_icon";
    div_cads_url.appendChild(myElement);
  }
  validationFlage=1;
 } else {
  if(validIcon)
    validationFlage=1;
 }
} 

if(document.getElementById('content_page').value == 0 && !isUrl(document.getElementById('web_url').value)){
 if(!document.getElementById('validation_web_url')){
  var div_cads_url = document.getElementById("web_url-element");
  var myElement = document.createElement("p");
  myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Website URL must be a valid web page.')); ?>';    myElement.setAttribute("class", "error");
  myElement.id = "validation_web_url";
  div_cads_url.appendChild(myElement);
}
validationFlage=1;
} 

urlfields.each(function(field, i) {
  if(document.getElementById('content_page').value == 0 && !isUrl(i.value)) {
    var res = (i.id).split('-');
    var num = res[0];
    if(document.getElementById(num + '-enable').value == 1) {
     if(!document.getElementById('validation_' + i.id)){
      var div_cads_url = i.parentNode;
      var myElement = document.createElement("p");
      myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Destination URL must be a valid web page.')); ?>';    
      myElement.setAttribute("class", "error");
      myElement.id = 'validation_' + i.id;
      div_cads_url.appendChild(myElement);
    }
    validationFlage=1;
  }
}
});

titlefields.each(function(field, i) {
  var res = (i.id).split('-');
  var num = res[0];
  if(document.getElementById(num + '-enable').value == 1) {
    if(i.value == ''){ 
     if(!document.getElementById('validation_' + i.id)){
      var div_cads_url = i.parentNode;
      var myElement = document.createElement("p");
      myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please enter a title for your ad.')); ?>';    
      myElement.setAttribute("class", "error");
      myElement.id = 'validation_' + i.id;
      div_cads_url.appendChild(myElement);
    }
    validationFlage=1;
  }
}
});

descfields.each(function(field, i) {
  var res = (i.id).split('-');
  var num = res[0];
  if(document.getElementById(num + '-enable').value == 1) {
    if(i.value == ''){   
     if(!document.getElementById('validation_' + i.id)){
      var div_cads_url = i.parentNode;
      var myElement = document.createElement("p");
      myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please enter description for your ad.')); ?>';    
      myElement.setAttribute("class", "error");
      myElement.id = 'validation_' + i.id;
      div_cads_url.appendChild(myElement);
    }
    validationFlage=1;
  }
}
});

imgfields.each(function(field, i) {
  var res = (i.id).split('_');
  var num = res[1];
  if(document.getElementById('ads_' + num +  '-enable').value == 1) {
    if(i.files.length == 0){   
     if(!document.getElementById('validation_' + i.id)){
      var div_cads_url = i.parentNode;
      var myElement = document.createElement("p");
      myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please choose a image for your ad.')); ?>';  
      <?php if($this->ads_format == 'video') { ?>
        myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please choose a video for your ad.')); ?>';
      <?php } ?>
      myElement.setAttribute("class", "error");
      myElement.id = 'validation_' + i.id;
      div_cads_url.appendChild(myElement);
    }
    validationFlage=1;
  } else {
  if(fileValid)
    validationFlage=1;
 }
}
});

if(validationFlage==1){
  return false;
}
return true;
  }
});

function backFeed(){
  document.getElementById('campaigindiv').style.display='block';
  if(document.getElementById('cmd_ad_type').value == 'boost') { 
    document.getElementById('feeddiv').style.display = 'none';
    return;
  };
}
</script>

<div id="campaigindiv">
  <?php echo $this->campform ?>
</div>
<?php if($this->ads_Type == 'boost') :?>
 <div id="feeddiv" style="display: none" >
    <?php include_once APPLICATION_PATH . '/application/modules/Sitead/views/scripts/_boostActionsList.tpl'; ?>
    <div id="slct_type_next"> 
      <button id="back_ad_type" onclick="backFeed()"><?php echo $this->translate('Back'); ?></button>
      <button onclick="getBoostPostFeed()"><?php echo $this->translate('Next'); ?></button>
    </div>
  </div>
<?php endif; ?>
<div class="settings" id="createaddiv"  style="display: none;">
  <div class="create-ad">
    <div class="create-ad-form">
      <?php echo $this->form ?>
    </div>
    <div class="ad-preview" id="ad_preview" >
       <div class="ad_preview_wpr">
      <h3><?php echo $this->translate('Preview');
       ?></h3>
       <div id="ad_preview_in_wrp">
      <?php include_once APPLICATION_PATH . '/application/modules/Sitead/views/scripts/_cardPictureImage.tpl'; ?>
    </div>
  </div>
    </div>
  </div>
</div>

<script type="text/javascript">

  function isUrl(s) {
    var regexp = /(http|https):\/\/(\w+:{0,1}\w*@)?(\S+)(:[0-9]+)?(\/|\/([\w#!:.?+=&%@!\-\/]))?/
    return regexp.test(s);
  }

  var validIcon = true;
  var fileValid = true;
  function iconupload(event){
    document.getElementById('ad_icon').innerHTML = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitead/externals/images/blankImage.png" />'
    if(document.getElementById('validation_web_icon')){
      document.getElementById("web_icon-element").removeChild(document.getElementById('validation_web_icon'));
    }

    var _validFileExtensions = ["jpg", "jpeg", "png","webp"]; 
    var sFileName =  event.target.files[0].type;
    var sFileSize =  event.target.files[0].size;
    var maxFileSize = 1024 * 1024 * <?php echo (int) ini_get('upload_max_filesize') ?>; // 1MB -> 1000 * 1024

        for (var j = 0; j < _validFileExtensions.length; j++) {
          var sCurExtension = _validFileExtensions[j];
          if (sFileName.substr(sFileName.length - sCurExtension.length, sCurExtension.length).toLowerCase() == sCurExtension.toLowerCase()) {
            validIcon = false;
          }
        }
        if (validIcon) {
          var div_image = document.getElementById("web_icon-element");
          var myElement = document.createElement("p");
          myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded image extension  is invalid.")) ?>";
          myElement.setAttribute("class", "error");
          myElement.id = "validation_web_icon";
          div_image.appendChild(myElement);
          return false;
        } 
        
        if(sFileSize > maxFileSize) {
          maxFileSize = maxFileSize / (1000 * 1024);
          var div_image = document.getElementById("web_icon-element");
          var myElement = document.createElement("p");
          myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded image size not more than accepted size ")) ?>" + maxFileSize + ' MB';
          myElement.setAttribute("class", "error");
          myElement.id = "validation_web_icon";
          div_image.appendChild(myElement);
          validIcon = true;
          return false;
        }
        
        var reader = new FileReader();
        reader.onload = function()
        {
          var output = document.getElementById('ad_icon');
          output.innerHTML = "<img src=" + reader.result + ">"
        }
        reader.readAsDataURL(event.target.files[0]);
        return false;
      }

      function imageupload(event) { 
        var id = event.target.id;
        var num = id.split('_')[1];
        if(document.getElementById('ads_' + num + '-enable') || num == 10) {
          document.getElementById('ad_photo_' + num).src = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitead/externals/images/blankImage.png" />'
          if(document.getElementById('validation_' + id)){
            event.target.parentNode.removeChild(document.getElementById('validation_' + id));
          }

          var _validFileExtensions = ["jpg", "jpeg", "png","webp"]; 
          var sFileName =  event.target.files[0].type;
          var sFileSize =  event.target.files[0].size;
          var maxFileSize = 1024 * 1024 * <?php echo (int) ini_get('upload_max_filesize') ?>; // 1MB -> 1024 * 1024

        for (var j = 0; j < _validFileExtensions.length; j++) {
          var sCurExtension = _validFileExtensions[j];
          if (sFileName.substr(sFileName.length - sCurExtension.length, sCurExtension.length).toLowerCase() == sCurExtension.toLowerCase()) {
            fileValid = false;
          }
        }
        if (fileValid) {
          var div_image = event.target.parentNode;
          var myElement = document.createElement("p");
          myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded image extension  is invalid.")) ?>";
          myElement.setAttribute("class", "error");
          myElement.id = "validation_" + id;
          div_image.appendChild(myElement);
          return false;
        } 
        
        if(sFileSize > maxFileSize) {
          var div_image = event.target.parentNode;
          var myElement = document.createElement("p");
          myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded image size not more than accepted size ")) ?>" + maxFileSize + ' MB';
          myElement.setAttribute("class", "error");
          myElement.id = "validation_" + id;
          div_image.appendChild(myElement);
          fileValid = true;
          return false;
        } 
        
        var reader = new FileReader();
        reader.onload = function()
        {
          var output = document.getElementById('ad_photo_' + num);
          output.innerHTML = "<img src=" + reader.result + ">"
        }
        reader.readAsDataURL(event.target.files[0]);
      }
      return false;
    }

    function videoupload(event) {
     var id = event.target.id;
     if(document.getElementById('validation_' + id)){
      event.target.parentNode.removeChild(document.getElementById('validation_' + id));
    }
    var _validFileExtensions = ["mp4"]; 
    var sFileName =  event.target.files[0].type;
    var sFileSize =  event.target.files[0].size;
    var maxFileSize = 1024 * 1024 * <?php echo (int) ini_get('upload_max_filesize') ?>; // 1MB -> 1024 * 1024

    for (var j = 0; j < _validFileExtensions.length; j++) {
      var sCurExtension = _validFileExtensions[j];
      if (sFileName.substr(sFileName.length - sCurExtension.length, sCurExtension.length).toLowerCase() == sCurExtension.toLowerCase()) {
        fileValid = false;
      }
    }
    if (fileValid) {
      var div_image = event.target.parentNode;
      var myElement = document.createElement("p");
      myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded video extension  is invalid.")) ?>";
      myElement.setAttribute("class", "error");
      myElement.id = "validation_" + id;
      div_image.appendChild(myElement);
      return false;
    } 

    if(sFileSize > maxFileSize) {
          maxFileSize = maxFileSize / (1024*1024);
          var div_image = event.target.parentNode;
          var myElement = document.createElement("p");
          myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded video size not more than accepted size ")) ?>" + maxFileSize + ' MB';
          myElement.setAttribute("class", "error");
          myElement.id = "validation_" + id;
          div_image.appendChild(myElement);
          fileValid = true;
          return false;
    } 
    var reader = new FileReader();
    reader.onload = function()
    {
      var output = document.getElementById('video_test');
      output.src = reader.result;
    }
    reader.readAsDataURL(event.target.files[0]);
    return false;
  }

  var calltoaction = function(event) {
    var id = event.target.id;
    var res = id.split('-');
    var num = res[0];
    var path = num.split('_')[1];
    if(document.getElementById(num + '-enable')) {
      var body = '';
      document.getElementById('call_to_action_' + path).style.display = 'none';
      if(event.target.value != '0' ){
        body = event.target.value;
        document.getElementById('call_to_action_' + path).style.display = 'block';
      }
      else {
        body =  '<?php echo $this->string()->escapeJavascript($this->translate("No Button")) ?>';
      }
      document.getElementById('call_to_action_' + path).innerHTML = '<a href="javascript:void(0);" >' + body + '</a>';
    }      
  }

    var setOverlay = function(event) {
      var id = event.target.id;
      var res = id.split('-');
      var num = res[0];
      var path = num.split('_')[1];
      if(document.getElementById(num + '-enable')) {
        var body = '';
        document.getElementById('ad_overlay_' + path).style.display = 'none';


        if(event.target.value != '0' ){
          body = event.target.value;
          document.getElementById('ad_overlay_' + path).style.display = 'block';

        }
        else{
          body =  '<?php echo $this->string()->escapeJavascript($this->translate("No Overlay")) ?>';
        }
        document.getElementById('ad_overlay_' + path).innerHTML =  body;
      }      
    }

    function getBoostPostFeed() {
      var actionId = document.getElementById('action_id').value;
      if(actionId == '' || actionId == 'undefined') {
        alert("Select a activity first which you want to boost");
      return;
    }

    en4.core.request.send(scriptJquery.ajax({
      'url' : en4.core.baseUrl+'sitead/index/get-boost-post-feed',
      'dataType' : 'html',
      'data' : {
        format : 'html',
        'id': actionId,
      },
      success : function(responseHTML) {
        //document.getElementById('campaign_id-wrapper').style.display = 'none';
        document.getElementById('feeddiv').style.display = 'none';
        document.getElementById('sitead_adinfo').style.display = 'none';
        document.getElementById('ad_preview_in_wrp').innerHTML = responseHTML;
        document.getElementById('ad_preview_in_wrp').setAttribute('class', 'ad_preview_in_wrp boost');
        if(document.getElementById('sitead_display_1'))
          document.getElementById('sitead_display_1').style.display = 'none';
        if(document.getElementById('sitead_display_2'))
          document.getElementById('sitead_display_2').style.display = 'none';
        document.getElementById('ad_heading_design-wrapper').style.display = 'none';
        scriptJquery('#ad_heading_top-wrapper').hide();
        document.getElementById('createaddiv').style.display = 'block';
        document.getElementById('resource_id').value = document.getElementById('action_id').value;
        document.getElementById('resource_type').value = 'boost';
      }
    }));
}
</script>

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() { 
    if(document.getElementById('location') && (('<?php echo !Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0);?>') || ('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0);?>' && '<?php echo !Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecificcontent', 0); ?>'))){
      var autocompleteSECreateLocation = new google.maps.places.Autocomplete(document.getElementById('location'));
      <?php include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/location.tpl'; ?>
    }
  });
</script>
<?php else : ?>
  <?php if(!Engine_Api::_()->seaocore()->checkModuleNameAndNavigation()):?>
    <?php if (engine_count($this->navigation)): ?>
      <?php
       $this->navigation()->menu()->setContainer($this->navigation)->render();
    ?>
  <?php endif; ?>
<?php endif; ?> 
 <div class="tip">
    <span>
      <?php
      echo $this->translate("You have reached maximum no of Ads create in this package. Please click %1shere%2s to contact sales team for advertising.", "<a href= '". $this->url(array('page_id' => 4), 'sitead_help', true)."' >", "</a>");
      ?>
    </span>
  </div> 
<?php endif; ?>