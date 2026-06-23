<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl  2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<?php include_once APPLICATION_PATH . '/application/modules/Sitead/views/scripts/_partialCreate.tpl'; ?>
<?php if(!Engine_Api::_()->seaocore()->checkModuleNameAndNavigation()):?>
<?php if (engine_count($this->navigation)): ?>
 <?php $this->navigation()->menu()->setContainer($this->navigation)->render();?>
<?php endif; ?>
<?php endif; ?> 
<?php
$this->headLink()
->appendStylesheet($this->layout()->staticBaseUrl . 'externals/calendar/styles.css');
?>
<script type="text/javascript">
  function cancel(){
   url='<?php echo $this->url(array('ad_id' => $this->userAds_id), 'sitead_userad', true) ?>';

   parent.window.location.href=url;
 }
</script>
<?php  if( !empty($this->is_customAs_enabled) && !empty($this->is_moduleAds_enabled) ) { ?>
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
<?php } ?>

<script type="text/javascript">

  var is_edit_image =  '<?php echo $this->is_photo_id; ?>';
  function contenttype(contentKey) {
  }

  window.addEventListener('DOMContentLoaded', function() {
    var ad_format = '<?php echo $this->ads_format ?>';
    var slides = '<?php echo $this->slides_count ?>';
    var checkSlide = <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('ad.slide.limit', 2) ?>;
    if(slides > checkSlide)
      slides = checkSlide; 
    document.getElementById('campaign_id-wrapper').style.display = 'none';
    // document.getElementById('campaign_name').value =  document.getElementById('campaign_id').getSelected()[0].innerHTML;
    let yourSelect = document.getElementById( "campaign_id" );
    document.getElementById('campaign_name').value = yourSelect.options[yourSelect.selectedIndex].innerHTML;
    document.getElementById('continue_review').style.display = 'none';
    document.getElementById('overlay-wrapper').style.display = 'none';
    if(ad_format == 'carousel') {
      for(i = 1; i <= 9; i++) {
        document.getElementById('sitead_display_' + i).style.display = 'none';
        document.getElementById('ads_' + i + '-enable').value = 0;
        document.getElementById('overlay-wrapper').style.display = 'block';
      }
      if(checkSlide == 2)
        scriptJquery('#button_add').hide();
    }
    
    document.getElementById('sitead_display_1').style.display = 'block';
    for (var i = 1; i <= slides; i++) {
     document.getElementById('ads_' + i + '-enable').value = 1;
   }


   if($m("enable_end_date").checked)
    enableEndDate();

      // Hide Audience Heading if no Target Selected
      <?php if($this->showTargetingTitle == 0) : ?>
        document.getElementById('ad_heading_targeting-wrapper').style.display = 'none';
      <?php endif ?>

      if(document.getElementById('is_edit_content').value != 0){
        var subcatss = '<?php echo $this->edit_sub_title; ?>' . split("::");
        addOption(document.getElementById('title')," ", '0');
        for (var i=0; i < subcatss.length;++i){
          var subcatsss = subcatss[i].split("_");
          addOption(document.getElementById('title'), subcatsss[0], subcatsss[1]);
        }
        document.getElementById('title').value = document.getElementById('resource_id').value;
        if( document.getElementById('resource_type') && document.getElementById('resource_id') ) {
          document.getElementById('create_feature').value = document.getElementById('resource_type').value;
          document.getElementById('content_page').value = 1;
        }
      }
      profileFields('<?php echo  $this->profileSelect_id ?>');
      <?php if($this->noProfile) : ?>
       scriptJquery('#field_profile').hide();
     <?php endif; ?>


     document.getElementById('continue_1').addEventListener("click", function(e){
      var flage = true;
      var flage = checkValidation();
      if (document.getElementById('cads_end_date-date').value == "" && !$m("enable_end_date").checked )
      {
        if(!document.getElementById('validation_cads_end_date-element')){
          var div_cads_end_date = document.getElementById("cads_end_date-element");
          var myElement = document.createElement("p");
          myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("End Date not selected.")) ?>';
          myElement.setAttribute('class', "error");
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
            myElement.setAttribute('class', "error");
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
          myElement.setAttribute('class', "error");
          myElement.id = "validation_card_url-element";
          div_card_url.appendChild(myElement);
        }
        flage=false;
      }
      if (document.getElementById('imageenable').value == 0 ) {
        if(document.getElementById('Filedata_10').files.length == 0){
         if(!document.getElementById('validation_Filedata_10')){
          var div_cads_url = document.getElementById('Filedata_10').parentNode;
          var myElement = document.createElement("p");
          myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please choose a card image for ad.')); ?>';  
          myElement.setAttribute('class', "error");
          myElement.id = "validation_Filedata_10";
          div_cads_url.appendChild(myElement);
        }
        validationFlage=1;
      }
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

     document.getElementById('imageenable').value=1;
      // if( is_edit_image != 0 ) {
        document.getElementById('ad_icon').innerHTML = ('<?php echo $this->itemPhoto($this->userAds, '', '' , array()); ?>');
        var i = 1;
        <?php foreach ($this->useradsinfo_array as  $useradsinfo): ?>
          if(document.getElementById('cmd_ad_format').value == 'video') {
           document.getElementById('video_test').src = '<?php echo $this->video_location ?>';
         } else  {
           if(i <=  slides) {
             <?php if (empty($useradsinfo['type'])) { ?>
               document.getElementById('ad_photo_'+ i).innerHTML = ('<?php echo $this->htmlImage($useradsinfo->getIconUrl()); ?>');
             <?php } ?>
             i++;
            } else { 
            document.getElementById('ad_photo_10').innerHTML = ('<?php echo $this->htmlImage($useradsinfo->getIconUrl()); ?>');
            document.getElementById('card_link').innerHTML = document.getElementById('card_title').value;
            document.getElementById('sitead_endcard').style.display = 'block';
           }
        }

      <?php endforeach ?>
     // } 

     document.getElementById('ad_name').innerHTML ='<a href="javascript:void(0);">'+document.getElementById('web_name').value+'</a>';

     var titlefields = scriptJquery(".ads_name");
     var num =1;
     titlefields.each(function(field, i) {
      var res = (i.id).split('-');
      var dec = res[0];
      if(document.getElementById(dec + '-enable').value == 1) {
        document.getElementById('ad_title_' + num).innerHTML = '<a href="javascript:void(0);" >'+ i.value+'</a>';
      }
      num++;
    });

     var descfields = scriptJquery(".ads_desc");
     var num = 1; 
     descfields.each(function(field, i) {
      var res = (i.id).split('-');
      var dec = res[0];
      if(document.getElementById(dec + '-enable').value == 1) {
        document.getElementById('ad_body_'+ num).innerHTML = i.value;
      }
      num++;
    });

     var ctafields = scriptJquery(".ads_cta");
     var num = 1; 
     ctafields.each(function(field, i) {
      var res = (i.id).split('-');
      var dec = res[0];
      if(document.getElementById(dec + '-enable').value == 1) {
        document.getElementById('call_to_action_' + num).innerHTML = '<a href="javascript:void(0);" >' + i.value + '</a>';
        if(i.value != 0) {
          document.getElementById('call_to_action_' + num).style.display = 'block';
        }
      }
      num++;
    });

     <?php if($this->ads_format == 'carousel') : ?>
       var overlayfields = scriptJquery('.ads_overlay');
       var num = 1; 
       overlayfields.each(function(field, i) {
        var res = (i.id).split('-');
        var dec = res[0];
        if(document.getElementById(dec + '-enable').value == 1) {
          document.getElementById('ad_overlay_' + num).innerHTML = '<a href="javascript:void(0);" >' + i.value + '</a>';
          if(i.value != 0) {
            document.getElementById('ad_overlay_' + num).style.display = 'block';
          }
        }
        num++;
      });
     <?php endif;?> 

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
       var id = (this).id;
       if(document.getElementById('validation_' + id)){
        (this).parentNode.removeChild(document.getElementById('validation_' + id));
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
       else
       { 
         document.getElementById('ad_body_' + path).innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("Description")) ?>';
       }
     }
   });

     document.getElementById('enable_end_date').addEventListener('click', function() {
       enableEndDate();
     });
   });


function imposeMaxLength(Object, MaxLen)
{ 
  return (Object.value.length <= MaxLen);
}

function removeImage(){
  $m('ad_photo').innerHTML='<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitead/externals/images/blankImage.png" />';
  document.getElementById('imageName').value='';
  document.getElementById('image').value='';
  document.getElementById('imageenable').value=0;
  document.getElementById("remove_image_link").style.display='none';
}


function nameTextLimt(thisName){
  var maxTitle=<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('ad.char.title', 25) ?>;
  var text = thisName.value;
  title_count=maxTitle-text.length;
  if( document.getElementById('profile_address_text') ) {
    if(title_count>=0)
    {
     document.getElementById('profile_address_text').innerHTML = title_count;
   }
   else
   {
     document.getElementById('profile_address_text').innerHTML="0";
   }
 }
}


</script> 

<div class="settings" id="createaddiv">
  <div class="create-ad">
    <div class="create-ad-form">
      <?php echo $this->form ?>
      <div style="margin-left:20px;" > <button id="continue_1" style="float: left;"><?php echo $this->translate("Save") ?></button>
       <div style="margin-top: 5px;margin-left: 5px; float: left;" > <?php echo $this->translate(" or ") ?><a href="javascript:void(0);" onclick= "cancel()"><?php echo $this->translate("Cancel") ?></a> </div>
     </div>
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

 function checkValidation() {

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
      myElement.setAttribute('class', "error");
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
      myElement.setAttribute('class', "error");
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
          myElement.setAttribute('class', "error");
          myElement.id = "validation_subtitle";
          div_cads_body.appendChild(myElement);
      }
    }
  }

  if(document.getElementById('web_name').value == '') {
   if(!document.getElementById('validation_web_name')){
    var div_cads_url = document.getElementById("web_name-element");
    var myElement = document.createElement("p");
    myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please enter a ad name.')); ?>';    myElement.setAttribute('class', "error");
    myElement.id = "validation_web_name";
    div_cads_url.appendChild(myElement);
  }
  validationFlage=1;
}

if (document.getElementById('content_page').value == 0 && document.getElementById('imageenable').value == 0) {
  if(document.getElementById('web_icon').files.length == 0){
   if(!document.getElementById('validation_web_icon')){
    var div_cads_url = document.getElementById('web_icon').parentNode;
    var myElement = document.createElement("p");
    myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please choose a website icon for ad.')); ?>';  
    myElement.setAttribute('class', "error");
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
  myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please enter website url.')); ?>';    myElement.setAttribute('class', "error");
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
      myElement.setAttribute('class', "error");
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
      myElement.setAttribute('class', "error");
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
      myElement.setAttribute('class', "error");
      myElement.id = 'validation_' + i.id;
      div_cads_url.appendChild(myElement);
    }
    validationFlage=1;
  }
}
});

if (document.getElementById('imageenable').value == 0 ) {
  imgfields.each(function(i, field) {
    var res = (i.id).split('_');
    var num = res[1];
    if(document.getElementById('ads_' + num +  '-enable').value == 1) {
      if(i.files.length == 0){   
       if(!document.getElementById('validation_' + i.id)){
        var div_cads_url = i.parentNode;
        var myElement = document.createElement("p");
        myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate('Please choose a image for your ad.')); ?>';    
        myElement.setAttribute('class', "error");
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
}

if(validationFlage==1){
  return false;
}
return true;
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
    else{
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

function videoupload(event) {
 var id = event.target.id;
 if(document.getElementById('validation_' + id)){
  event.target.parentNode.removeChild(document.getElementById('validation_' + id));
}
var _validFileExtensions = ["mp4"]; 
var sFileName =  event.target.files[0].type;
var sFileSize =  event.target.files[0].size;
var maxFileSize = 1024 * 1024 * <?php echo (int) ini_get('upload_max_filesize') ?>;

for (var j = 0; j < _validFileExtensions.length; j++) {
  var sCurExtension = _validFileExtensions[j];
  if (sFileName.substr(sFileName.length - sCurExtension.length, sCurExtension.length).toLowerCase() == sCurExtension.toLowerCase()) {
    fileValid = true;
  }
}
if (!fileValid) {
  var div_image = event.target.parentNode;
  var myElement = document.createElement("p");
  myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded video extension  is invalid.")) ?>";
  myElement.setAttribute('class', "error");
  myElement.id = "validation_" + id;
  div_image.appendChild(myElement);
  return false;
} 

      if(sFileSize > maxFileSize) {
          maxFileSize = maxFileSize / (1024*1024);
          var div_image = event.target.parentNode;
          var myElement = document.createElement("p");
          myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded video size not more than accepted size ")) ?>" + maxFileSize + ' MB';
          myElement.setAttribute('class', "error");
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

var validIcon = true;
var fileValid = true;
function iconupload(event){
  document.getElementById('ad_icon').innerHTML = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitead/externals/images/blankImage.png" />'
  if(document.getElementById('validation_web_icon')){
    document.getElementById("web_icon-element").removeChild(document.getElementById('validation_web_icon'));
  }

  var _validFileExtensions = ["jpg", "jpeg", "png", "webp"]; 
  var sFileName =  event.target.files[0].type;
  var sFileSize =  event.target.files[0].size;
  var maxFileSize = 1024 * 1024 * <?php echo (int) ini_get('upload_max_filesize') ?>; // 1MB -> 1024 * 1024

        for (var j = 0; j < _validFileExtensions.length; j++) {
          var sCurExtension = _validFileExtensions[j];
          if (sFileName.substr(sFileName.length - sCurExtension.length, sCurExtension.length).toLowerCase() == sCurExtension.toLowerCase()) {
            validIcon = false;
          }
        }
        if (!fileValid) {
          var div_image = document.getElementById("web_icon-element");
          var myElement = document.createElement("p");
          myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded image extension  is invalid.")) ?>";
          myElement.setAttribute('class', "error");
          myElement.id = "validation_web_icon";
          div_image.appendChild(myElement);
          return false;
        } 
        
        if(sFileSize > maxFileSize) {
          maxFileSize = maxFileSize / 1000 * 1024;
          var div_image = document.getElementById("web_icon-element");
          var myElement = document.createElement("p");
          myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded image size not more than accepted size ")) ?>" + maxFileSize + ' MB';
          myElement.setAttribute('class', "error");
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

      function imageupload(event)
      { 

        var id = event.target.id;
        var num = id.split('_')[1];

        if(document.getElementById('ads_' + num + '-enable')) {
          document.getElementById('ad_photo_' + num).src = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitead/externals/images/blankImage.png" />'
          if(document.getElementById('validation_' + id)){
            event.target.parentNode.removeChild(document.getElementById('validation_' + id));
          }

          var _validFileExtensions = ["jpg", "jpeg", "png", "webp"]; 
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
          myElement.setAttribute('class', "error");
          myElement.id = "validation_" + id;
          div_image.appendChild(myElement);
          return false;
        } 
        
        if(sFileSize > maxFileSize) {
          maxFileSize = maxFileSize / 1000 * 1024;
          var div_image = event.target.parentNode;
          var myElement = document.createElement("p");
          myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("Sorry uploaded image size not more than ")) ?>";
          myElement.setAttribute('class', "error");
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

    function isUrl(s) {
      var regexp = /(http|https):\/\/(\w+:{0,1}\w*@)?(\S+)(:[0-9]+)?(\/|\/([\w#!:.?+=&%@!\-\/]))?/

      return regexp.test(s);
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