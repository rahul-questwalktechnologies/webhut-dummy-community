<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formSubcategory.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>


<?php

$cateDependencyArray = Engine_Api::_()->getDbTable('categories', 'sitestore')->getCatDependancyArray();

echo "
	<div id='subcategory_backgroundimage' class='form-wrapper'> </div>
	<div id='subcategory_id-wrapper' class='form-wrapper' style='display:none;'>
		<div id='subcategory_id-label' class='form-label'>
		 <label for='subcategory_id' class='optional'>" . $this->translate('Subcategory') . "</label>
		</div>
		<div id='subcategory_id-element' class='form-element'>
			<select name='subcategory_id' id='subcategory_id' onchange='changesubcategory(this.value);'>
	
			</select>
		</div>
	</div>";
?>
<?php
echo "
	<div id='subsubcategory_backgroundimage' class='form-wrapper'> </div>
	<div id='subsubcategory_id-wrapper' class='form-wrapper' style='display:none;'>
		<div id='subsubcategory_id-label' class='form-label'>
		 <label for='subsubcategory_id' class='optional'>" . $this->translate('3%s Level Category', "<sup>rd</sup>") . "</label>
		</div>
		<div id='subsubcategory_id-element' class='form-element'>
			<select name='subsubcategory_id' id='subsubcategory_id' >

			</select>
		</div>
	</div>";
?>
<script type="text/javascript">
  
  var cateDependencyArray = '<?php echo json_encode($cateDependencyArray); ?>';

  var sub = '';
  var subcatname = '';
  var show_subcat = 1;
	<?php if (!Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.category.edit', 0) && !empty($this->sitestore->category_id)) : ?>
    show_subcat = 0;
  <?php endif; ?>

    var subcategory = function(category_id, sub, subcatname)
    {
      
			scriptJquery('#subcategory_id-wrapper').css('display', 'none');
			scriptJquery('#subsubcategory_id-wrapper').css('display', 'none');

			if(cateDependencyArray.indexOf(category_id) == -1 || category_id == 0) {
				return;
			}      
      
  		if(scriptJquery('#buttons-wrapper').length) {
		  	scriptJquery('#buttons-wrapper').css('display', 'none');
			}
    	var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitestore_general', true);?>';
     
      scriptJquery('#subcategory_backgroundimage').css('display', 'block');
      scriptJquery('#subcategory_id').css('display', 'none');
      scriptJquery('#subsubcategory_id').css('display', 'none');
      if(scriptJquery('#subcategory_id-label')[0])
        scriptJquery('#subcategory_id-label').css('display', 'none');
        scriptJquery('#subcategory_backgroundimage').html('<div class="form-label"></div><div  class="form-element"><img src="'+en4.core.staticBaseUrl+'application/modules/Sitestore/externals/images/loading.gif" /></center></div>');
	    if(scriptJquery('#subsubcategory_id-label').length)
        scriptJquery('#subsubcategory_id-label').css('display', 'none');        

      en4.core.request.send(scriptJquery.ajax({      	
        url : url,
        dataType : 'json',
        data : {
          format : 'json', 
          category_id_temp : category_id
        },
        success : function(responseJSON) {          
  	  		if(scriptJquery('#buttons-wrapper')[0]) {
				  	scriptJquery('#buttons-wrapper').css('display', 'block');
					}
          scriptJquery('#subcategory_backgroundimage').css('display', 'none');
          clear('subcategory_id');
          var  subcatss = responseJSON.subcats;		

          addOption(scriptJquery('#subcategory_id')[0]," ", '0');
          for (i=0; i< subcatss.length; i++) {
            addOption(scriptJquery('#subcategory_id')[0], subcatss[i]['category_name'], subcatss[i]['category_id']);
            if(show_subcat == 0) {
              scriptJquery('#subcategory_id')[0].disabled = 'disabled';
              if(scriptJquery('#subsubcategory_id').length)
              scriptJquery('#subsubcategory_id')[0].disabled = 'disabled';
            }
            scriptJquery('#subcategory_id')[0].value = sub;
          }
				
          if(category_id == 0) {
            clear('subcategory_id');
            scriptJquery('#subcategory_id').css('display', 'none');
            if(scriptJquery('#subcategory_id-label').length)
              scriptJquery('#subcategory_id-label').css('display', 'none');
            if(scriptJquery('#subsubcategory_id-label').length)
              scriptJquery('#subsubcategory_id-label').css('display', 'none');
          }
        }
      }));
    };
	
    function clear(ddName)
    { 
      for (var i = (document.getElementById(ddName).options.length-1); i >= 0; i--) 
      { 
        document.getElementById(ddName).options[ i ]=null; 
      } 
    }	
	
    function addOption(selectbox,text,value )
    {
      var optn = document.createElement("OPTION");
      optn.text = text;
      optn.value = value;
	
      if(optn.text != '' && optn.value != '') {
        scriptJquery('#subcategory_id').css('display', 'block');
        if(scriptJquery('#subcategory_id-wrapper')[0])
          scriptJquery('#subcategory_id-wrapper').css('display', 'block');
        if(scriptJquery('#subcategory_id-label')[0])
          scriptJquery('#subcategory_id-label').css('display', 'block');
        selectbox.options.add(optn);
      } else {
        scriptJquery('#subcategory_id').css('display', 'none');
        if(scriptJquery('#subcategory_id-wrapper')[0])
          scriptJquery('#subcategory_id-wrapper').css('display', 'none');
        if(scriptJquery('#subcategory_id-label')[0])
          scriptJquery('#subcategory_id-label').css('display', 'none');
        selectbox.options.add(optn);
      }
	
    }

    function addSubOption(selectbox,text,value )
    {
      var optn = document.createElement("OPTION");
      optn.text = text;
      optn.value = value;
      if(optn.text != '' && optn.value != '') {
        scriptJquery('#subsubcategory_id').css('display', 'block');
         if(scriptJquery('#subsubcategory_id-wrapper')[0])
          scriptJquery('#subsubcategory_id-wrapper').css('display', 'block');
         if(scriptJquery('#subsubcategory_id-label')[0])
          scriptJquery('#subsubcategory_id-label').css('display', 'block');
        selectbox.options.add(optn);
      } else {
        scriptJquery('#subsubcategory_id').css('display', 'none');
         if(scriptJquery('#subsubcategory_id-wrapper')[0])
          scriptJquery('#subsubcategory_id-wrapper').css('display', 'none');
         if(scriptJquery('#subsubcategory_id-label')[0])
          scriptJquery('#subsubcategory_id-label').css('display', 'none');
        selectbox.options.add(optn);
      }

    }
	
    var cat = '<?php echo $this->category_id ?>';
    if(cat != '') {
      sub = '<?php echo $this->subcategory_id; ?>';
      subcatname = '<?php echo $this->subcategory_name; ?>';
      subcategory(cat, sub, subcatname);
    }


    function changesubcategory(subcatid) {
      
      scriptJquery('#subsubcategory_id-wrapper').css('display', 'none');
			if(cateDependencyArray.indexOf(subcatid) == -1 || subcatid == 0)
				return;      
      
      if(scriptJquery('#buttons-wrapper')[0]) {
		  	scriptJquery('#buttons-wrapper').css('display', 'none');
			}
      var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitestore_general', true);?>';
      scriptJquery('#subsubcategory_backgroundimage').css('display', 'block');
      scriptJquery('#subsubcategory_id').css('display', 'none');
      if(scriptJquery('#subsubcategory_id-label')[0])
        scriptJquery('#subsubcategory_id-label').css('display', 'none');
        scriptJquery('#subsubcategory_backgroundimage')[0].innerHTML = '<div class="form-label"></div><div  class="form-element"><img src="'+en4.core.staticBaseUrl+'application/modules/Sitestore/externals/images/loading.gif" /></center></div>';
        en4.core.request.send(scriptJquery.ajax({
        url : url,
        data : {
          format : 'json',
          subcategory_id_temp : subcatid
        },
        success : function(responseJSON) {
  	  		if(scriptJquery('#buttons-wrapper')[0]) {
				  	scriptJquery('#buttons-wrapper').css('display', 'block');
					}
          scriptJquery('#subsubcategory_backgroundimage').css('display', 'none');
          clear('subsubcategory_id');
          var  subsubcatss = responseJSON.subsubcats;

          addSubOption(scriptJquery('#subsubcategory_id')[0]," ", '0');
          for (i=0; i< subsubcatss.length; i++) {
            addSubOption(scriptJquery('#subsubcategory_id')[0], subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
          }
        }
      }));
    }

</script>
