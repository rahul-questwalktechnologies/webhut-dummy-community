<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagepoll
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 
  include APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/Adintegration.tpl';
?>
<?php 
	$this->headLink()
  ->appendStylesheet($this->layout()->staticBaseUrl
    . 'application/modules/Sitepagepoll/externals/styles/style_sitepagepoll.css')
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
    <?php echo $this->htmlLink($this->sitepage->getHref(array('tab'=>$this->tab_selected_id)), $this->translate('Polls')) ?>
  </h2>
</div>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('communityad') && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.communityads', 1) && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.adpollcreate', 3) && $page_communityad_integration && Engine_Api::_()->sitepage()->showAdWithPackage($this->sitepage)): ?>
  <div class="layout_right" id="communityad_pollcreate">

				<?php
					echo $this->content()->renderWidget("communityad.ads", array( "itemCount"=>Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.adpollcreate', 3),"loaded_by_ajax"=>0,'widgetId'=>"page_pollcreate")); 			 
				?>
  </div>
<?php endif; ?>
<div class="layout_middle">
  <div class='global_form'>
    <?php echo $this->form->render($this) ?>  
    <a href="javascript: void(0);" onclick="return addAnotherOption();" id="addOptionLink"><?php echo $this->translate("Add another option") ?></a>

    <script type="text/javascript">
      //<!--

      en4.core.runonce.add(function(){

        // check end date and make it the same date if it's too
        cal_end_time.calendars[0].start = new Date( scriptJquery('#end_time-date').val() );
        // redraw calendar
        cal_end_time.navigate(cal_end_time.calendars[0], 'm', 1);
        cal_end_time.navigate(cal_end_time.calendars[0], 'm', -1);

      });

      var maxOptions = <?php echo $this->maxOptions ?>;
      var options = <?php echo Zend_Json::encode($this->options) ?>;
  
      window.addEventListener('DOMContentLoaded', function() {
        if( typeof(options) == 'array' && options.length > 0 ) {
          options.forEach(function(label) {
            addAnotherOption(true, label);
          });
          if( options.length == 1 ) {
            addAnotherOption(true);
          }
        } else {
          // display two boxes to start with
          addAnotherOption(true);
          addAnotherOption(true);
      
        }
        if(document.getElementById('end_settings-1').checked) {
          document.getElementById("end_time-wrapper").style.display = "block";
        }
   
      });

      function addAnotherOption(dontFocus, label) {
        if (maxOptions && scriptJquery('input.sitepagepollOptionInput').length >= maxOptions) {
          return !alert(new String('<?php echo $this->string()->escapeJavascript($this->translate("A maximum of %s options are permitted.")) ?>').replace(/%s/, maxOptions));
          return false;
        }
    
        var optionElement = scriptJquery.crtEle('input', {
          'type': 'text',
          'name': 'optionsArray[]',
          'class': 'sitepagepollOptionInput',
          'value': (label == undefined) ? '' : label,
          }).on('keydown', function(event){
            if (event.key == 'enter') {
              if (this.value.trim().length > 0) {
                addAnotherOption();
                return false;
              } else
              return true;
            } else
            return true;
            } 
          );
        var optionParent  = scriptJquery('#options').parent();
        if (dontFocus)
          optionElement.injectSeaoCustom(optionParent);
        else
          optionElement.injectSeaoCustom(optionParent).focus();
    
        scriptJquery('#addOptionLink').injectSeaoCustom(optionParent);

        if (maxOptions && scriptJquery('input.sitepagepollOptionInput').length >= maxOptions)
          document.getElementById('addOptionLink').remove();

        return false;
      }
      // -->
    </script>
  </div>
</div> 

<script type="text/javascript">
  var myCalStart = false;
  var myCalEnd = false;

 var endsettingss = 0;
  
  function updateTextFields(value) {
		if (value == 0)
    {
      if(scriptJquery("#end_time-wrapper").length)
      scriptJquery("#end_time-wrapper").css('display','none');
    } else if (value == 1)
    { if(scriptJquery("#end_time-wrapper").length)
      scriptJquery("#end_time-wrapper").css('display','block');
    }
  }

  en4.core.runonce.add(updateTextFields(endsettingss));

</script>
