<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php

?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  // Populate data
  var maxRecipients = 5;
  var to = {
    id : false,
    type : false,
    guid : false,
    title : false
  };
  
  var isPopulated = false;

  <?php if( !empty($this->isPopulated) && !empty($this->toObject) ): ?>
  isPopulated = true;
  to = {
    id : <?php echo sprintf("%d", $this->toObject->getIdentity()) ?>,
    type : '<?php echo $this->toObject->getType() ?>',
    guid : '<?php echo $this->toObject->getGuid() ?>',
    title : '<?php echo $this->string()->escapeJavascript($this->toObject->getTitle()) ?>'
  };
<?php endif; ?>

function removeFromToValue(id, elmentValue,element) {
    // code to change the values in the hidden field to have updated values
    // when recipients are removed.
    var toValues = scriptJquery('#elmentValue').val();
    var toValueArray = toValues.split(",");
    var toValueIndex = "";

    var checkMulti = id.search(/,/);

    // check if we are removing multiple recipients
    if (checkMulti!=-1) {
      var recipientsArray = id.split(",");
      for (var i = 0; i < recipientsArray.length; i++){
        removeToValue(recipientsArray[i], toValueArray, elmentValue);
      }
    }
    else {
      removeToValue(id, toValueArray, elmentValue);
    }

    // hide the wrapper for usernames if it is empty
    if (scriptJquery('#elmentValue').val()==""){
      scriptJquery('#elmentValue+-wrapper').css('height', '0');
      scriptJquery('#elmentValue+-wrapper').css('display', 'none');
    }
    scriptJquery('#element').prop('disabled', true);
  }

  function removeToValue(id, toValueArray, elmentValue) {
    for (var i = 0; i < toValueArray.length; i++){
      if (toValueArray[i]==id) toValueIndex =i;
    }

    toValueArray.splice(toValueIndex, 1);
    scriptJquery('#elmentValue').val(toValueArray.join());
  }
  
  var packageRequest;
  
  en4.core.runonce.add(function() {

    var package_ids = 'package_ids';
    var package_name_select = 'package_name_select';
    <?php if( !empty($this->packageArray) ): ?>
     <?php foreach ($this->packageArray as $ck => $cv):  ?>
      var toID = '<?php echo $ck ?>';
      var name = '<?php echo $cv ?>';
      var myElement = scriptJquery.crtEle("span");
      myElement.id = "tospan" + "_" + name + "_" + toID;
      myElement.setAttribute("class", "tag");
      myElement.innerHTML = name + " <a href='javascript:void(0);' onclick='this.parentNode.destroy();removeFromToValue(\""+toID+"\", \""+package_ids+"\", \""+package_name_select+"\");'><?php if (empty($this->usgaeCount)) : ?>x<?php endif; ?></a>";
      scriptJquery('#package_ids-element').appendChild(myElement);
      scriptJquery('#package_ids-wrapper').css('height', 'auto');
    <?php endforeach;?>
  <?php endif; ?>
  
  var user_ids = 'user_ids';
  var user_ids_select = 'user_ids_select';
  <?php if( !empty($this->userArray)  ): ?>
    <?php foreach ($this->userArray as $ck => $cv):  ?>
      var toID = '<?php echo $ck ?>';
      var name = '<?php echo $cv ?>';
      var myElement = scriptJquery.crtEle("span");
      myElement.id = "tospan" + "_" + name + "_" + toID;
      myElement.setAttribute("class", "tag");
      myElement.innerHTML = name + " <a href='javascript:void(0);' onclick='this.parentNode.destroy();removeFromToValue(\""+toID+"\", \""+user_ids+"\", \""+user_ids_select+"\");'><?php if (empty($this->usgaeCount)) : ?>x<?php endif; ?></a>";
      scriptJquery('#user_ids-element').appendChild(myElement);
      scriptJquery('#user_ids-wrapper').css('height', 'auto');
    <?php endforeach;?>
  <?php endif; ?>

   // if( !isPopulated ) { // NOT POPULATED

    scriptJquery('#user_ids_select').selectize({
      maxItems: maxRecipients,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: false,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'sitecoupon', 'controller' => 'manage', 'action' => 'getusers'), 'admin_default', true) ?>',
          data: { 
            user_ids_select: query,               
          },
          success: function (transformed) {
            callback(transformed);
          },
          error: function () {
            callback([]);
          }
        });
      },
      render: {
        option: function(item, escape) {
          var choice = scriptJquery.crtEle('li', {
            'class': 'autocompleter-choices',
            'id':item.label
          }).html(item.photo);
          
          scriptJquery.crtEle('div', {
            'class': 'autocompleter-choice'
          }).html(item.label).appendTo(choice);
          
          return choice;
        }
      },
      onItemAdd: function(value, $item) {
        if (scriptJquery('#user_ids-wrapper').length) {
          scriptJquery('#user_ids-wrapper').css('display','block');
        }          
      }
    });



  scriptJquery('#user_ids_select').selectize({
    maxItems: maxRecipients,
    valueField: 'label',
    labelField: 'label',
    searchField: 'label',
    create: false,
    load: function(query, callback) {
      if (!query.length) return callback();
      scriptJquery.ajax({
        url: '<?php echo $this->url(array('module' => 'sitecoupon', 'controller' => 'coupon', 'action' => 'getpackage'), 'admin_default', true) ?>',
        data: { 
          package_name_select: query,               
        },
        success: function (transformed) {
          callback(transformed);
        },
        error: function () {
          callback([]);
        }
      });
    },
    render: {
      option: function(item, escape) {
        var choice = scriptJquery.crtEle('li', {
         'class': 'autocompleter-choices',
         'id':item.label
       }).html(item.photo);

        scriptJquery.crtEle('div', {
         'html': item.label,
         'class': 'autocompleter-choice'
       }).html(item.label).appendTo(choice);

        return choice;
      }
    },
    onItemAdd: function(value, $item) {
      if(scriptJquery('#package_ids-wrapper').length) {
       scriptJquery('#package_ids-wrapper').css('display','block');
     }      
   }
 });
});

function getPackageType(){
  return {
    'package_type':scriptJquery('#'+package_type).val()
  }
}

</script>

<h2><?php echo $this->translate('Discount Coupons Plugin') ?></h2>
<?php if( engine_count($this->navigation) ): ?>
  <div class='tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render(); ?>
  </div>
<?php endif; ?>

<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitecoupon', 'controller' => 'manage', 'action' => 'index'), $this->translate("Back to Manage Coupons"), array('class'=>'seaocore_icon_back buttonlink')) ?>

<br style="clear:both;" /><br />
<div class="seaocore_settings_form">
	<div class='settings'>
   <?php		echo $this->form->render($this); ?>
 </div>
</div>
<style type="text/css">
  #expirydate-wrapper{
   border-top:none;
   padding-top:0px;
 }
</style>

<script type="text/javascript">
	<?php	 
 if (!empty($this->package_type)) { $tempMod = 1; } else { $tempMod = 0; }
 if (!empty($this->restriction_type)) { $temp = $this->restriction_type; } else { $temp = 0; }
 if (!empty($this->end_settings)) { $tempDate = $this->end_settings; } else { $tempDate = 0; }
 ?>

 window.addEventListener('DOMContentLoaded', function(){

  showprofileOption('<?php echo $temp ?>' ,1);
  setModuleName('<?php echo $tempMod ?>',1);
  updateTextFields('<?php echo $tempDate ?>');

  <?php if (!empty($this->package_ids)) { ?>
   scriptJquery('#package_name_select-wrapper').css('display','block');
   scriptJquery('#package_ids-wrapper').css('display','block');
			//scriptJquery('#packagename-wrapper').css('display','none');
		<?php } // else { ?>
		   // scriptJquery('#packagename-wrapper').css('display','none');
       <?php //} ?>
       <?php if($this->restriction_type == 0) { ?>
         scriptJquery('#level_ids-wrapper').css('display','none');
			//scriptJquery('#user_name-wrapper').css('display','none');
		<?php } elseif($this->restriction_type == 1) { ?>
			scriptJquery('#level_ids-wrapper').css('display','block');
			//scriptJquery('#user_name-wrapper').css('display','none');
		<?php } elseif ($this->restriction_type == 2) { ?>
			scriptJquery('#user_ids-wrapper').css('display','block');
			scriptJquery('#user_ids_select-wrapper').css('display','block'); 
		<?php } ?>

    if('<?php echo Engine_Api::_()->hasModuleBootstrap('sitegateway'); ?>') {
      showDurationOptions('<?php echo $this->duration; ?>');
    }            
  });

 function showprofileOption(options,notremove) {

  scriptJquery('#user_ids_select').val('');
  

  if(notremove != 1) {
    scriptJquery('#user_ids-wrapper').find('.tag').each(function(el){
      el.remove();
    });
    scriptJquery('#user_ids_select').focus();
    scriptJquery('#user_ids').val('');
  }

  if(options == 0) {
   scriptJquery('#level_ids-wrapper').css('display','none');
   scriptJquery('#user_ids-wrapper').css('display','none');			
   if(scriptJquery('#user_ids_select-wrapper'))
     scriptJquery('#user_ids_select-wrapper').css('display','none');
 }
 else if(options == 1) {
   scriptJquery('#level_ids-wrapper').css('display','block');
   scriptJquery('#user_ids-wrapper').css('display','none');
   if(scriptJquery('#user_ids_select-wrapper'))
     scriptJquery('#user_ids_select-wrapper').css('display','none'); 
 } 
 else if (options == 2) {
   scriptJquery('#level_ids-wrapper').css('display','none');
   scriptJquery('#user_ids-wrapper').css('display','none');
   if(scriptJquery('#user_ids_select-wrapper'))
     scriptJquery('#user_ids_select-wrapper').css('display','block'); 
 }
}

function setModuleName(option, notremove) {

  scriptJquery('#package_name_select').val('');

  if (option == 'payment_package') {
   scriptJquery('#package_name_select-label').html('<label class="optional" id="package_name_select" for="package_name_select">Plan Names</label>');
   scriptJquery('#package_name_select-element').find('.description').html('Select the subscription plans for which this coupon should be applicable. (Use the auto-suggest field to select plans. Note : Leave this field empty to enable this coupon code for all the subscription plans. You can add maximum of 5 plans.');
 } else {
   scriptJquery('#package_name_select-label').html('<label class="optional" for="package_name_select">Package Names</label>');
   scriptJquery('#package_name_select-element').find('.description').html('Select the packages of the product type chosen above for which this coupon should be applicable. (Use the auto-suggest field to select packages. Note: Leave this field empty to enable this coupon code for all the packages of the above chosen product type. You can add maximum of 5 packages.)');
 }


 if(notremove != 1) {
  scriptJquery('#package_ids-wrapper').find('.tag').each(function(el){
    el.remove();
  });
  scriptJquery('#package_name_select').focus();
  scriptJquery('#package_ids').val('');
}

if(option == 0) {
 if(scriptJquery('#package_name_select-wrapper'))
   scriptJquery('#package_name_select-wrapper').css('display','none');
 scriptJquery('#package_ids-wrapper').css('display','none');
}
else {
  if(scriptJquery('#package_name_select-wrapper'))
    scriptJquery('#package_name_select-wrapper').css('display','block');
  scriptJquery('#package_ids-wrapper').css('display','none');
}
}
function updateTextFields(option) {
  if(option == 0) {
   if (scriptJquery('#expirydate-wrapper'))
    scriptJquery('#expirydate-wrapper').css('display','none');
}
else {
 if (scriptJquery('#expirydate-wrapper'))
  scriptJquery('#expirydate-wrapper').css('display','block');
}		
}
</script>
<script type="text/javascript">
  en4.core.runonce.add(function()
  {
    en4.core.runonce.add(function init()
    {
      monthList = [];
      myCal = new Calendar({ 'start_cal[date]': 'M d Y', 'end_cal[date]' : 'M d Y' }, {
        classes: ['event_calendar'],
        pad: 0,
        direction: 0
      });
    });
  });


  en4.core.runonce.add(function(){

    // check end date and make it the same date if it's too
    cal_startdate.calendars[0].start = new Date( document.getElementById('startdate-date').val() );
    // redraw calendar
    cal_startdate.navigate(cal_startdate.calendars[0], 'm', 1);
    cal_startdate.navigate(cal_startdate.calendars[0], 'm', -1);

    cal_startdate_onHideStart();
    // cal_endtime_onHideStart();
  });
  
  var cal_startdate_onHideStart = function() {
    // check end date and make it the same date if it's too
    cal_expirydate.calendars[0].start = new Date( scriptJquery('#'+startdate-date).val());

    // redraw calendar
    cal_expirydate.navigate(cal_expirydate.calendars[0], 'm', 1);
    cal_expirydate.navigate(cal_expirydate.calendars[0], 'm', -1);
  }
  
  var cal_expirydate_onHideStart = function() {
    // check start date and make it the same date if it's too
    cal_startdate.calendars[0].end = new Date( scriptJquery('#'+expirydate-date).val() );

    // redraw calendar
    cal_startdate.navigate(cal_startdate.calendars[0], 'm', 1);
    cal_startdate.navigate(cal_startdate.calendars[0], 'm', -1);
  }

  window.addEventListener('DOMContentLoaded', function(){

    if(scriptJquery('#expirydate-minute')) {
      scriptJquery('#expirydate-minute').css('display','none');
    }
    
    if(scriptJquery('#expirydate-ampm')) {
      scriptJquery('#expirydate-ampm').css('display','none');
    }
    
    if(scriptJquery('#expirydate-hour')) {
      scriptJquery('#expirydate-hour').css('display','none');
    }
    
    if(scriptJquery('#startdate-minute')) {
      scriptJquery('#startdate-minute').css('display','none');
    }
    
    if(scriptJquery('#startdate-ampm')) {
      scriptJquery('#startdate-ampm').css('display','none');
    }
    
    if(scriptJquery('#startdate-hour')) {
      scriptJquery('#startdate-hour').css('display','none');
    }
    
  });
  
  if(scriptJquery('#expirydate-minute')) {
    scriptJquery('#expirydate-minute').css('display','none');
  }

  if(scriptJquery('#expirydate-ampm')) {
    scriptJquery('#expirydate-ampm').css('display','none');
  }

  if(scriptJquery('#expirydate-hour')) {
    scriptJquery('#expirydate-hour').css('display','none');
  }

  if(scriptJquery('#startdate-minute')) {
    scriptJquery('#startdate-minute').css('display','none');
  }

  if(scriptJquery('#startdate-ampm')) {
    scriptJquery('#startdate-ampm').css('display','none');
  }

  if(scriptJquery('#startdate-hour')) {
    scriptJquery('#startdate-hour').css('display','none');
  }

  function showDurationOptions(duration) {

    if(scriptJquery('#duration_in_months-wrapper') && duration == 'repeating') {
      scriptJquery('#duration_in_months-wrapper').css('display','block');
    }
    else if(scriptJquery('#duration_in_months-wrapper')) {
      scriptJquery('#duration_in_months-wrapper').css('display','none');
    }
  }    
</script>
