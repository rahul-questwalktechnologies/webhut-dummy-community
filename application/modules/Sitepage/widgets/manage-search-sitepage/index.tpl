<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: manage.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<script type="text/javascript">
  
  window.addEventListener('DOMContentLoaded', function() {
		new google.maps.places.Autocomplete(document.getElementById('sitepage_location'));
  });
</script>

<?php
	$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/styles.css');
?>

<script type="text/javascript">
  var pageAction =function(page){
    document.getElementById('page').value = page;
    document.getElementById('filter_form').submit();
  }
   var searchSitepages = function() {

		var formElements = scriptJquery('#filter_form').find('li');
		formElements.each( function(i, el) {
			var field_style = el.style.display;
			if(field_style == 'none') {
				scriptJquery(el).remove();
			}
		});

    document.getElementById('filter_form').submit();
  }
  en4.core.runonce.add(function(){
    scriptJquery('#filter_form input[type=text]').each(function(i, f) {
      if (f.value == '' && f.id.match(/\min$/)) {
        new OverText(f, {'textOverride':'min','element':'span'});
        //f.set('class', 'integer_field_unselected');
      }
      if (f.value == '' && f.id.match(/\max$/)) {
        new OverText(f, {'textOverride':'max','element':'span'});
        //f.set('class', 'integer_field_unselected');
      }
    });
  });

  window.addEventListener('onChangeFields', function() {
    var firstSep = scriptJquery('li.browse-separator-wrapper')[0];
    var lastSep;
    var nextEl = scriptJquery(firstSep);
    var allHidden = true;
    do {
      nextEl = nextEl.nextAll();
      if( nextEl.prop('class') == 'browse-separator-wrapper' ) {
        lastSep = nextEl;
        nextEl = false;
      } else {
        allHidden = allHidden && ( nextEl.css('display') == 'none' );
      }
    } while( nextEl );
    if( lastSep ) {
      lastSep.css('display', (allHidden ? 'none' : ''));
    }
  });
</script>

<?php
  /* Include the common user-end field switching javascript */
  echo $this->partial('_jsSwitch.tpl', 'seaocore', array(
    ))
?>
 
<div class="seaocore_searchform_criteria">
    <?php echo $this->form->render($this) ?>
</div>	
	
	<form name="setSession_form" method="post" id="setSession_form" action="<?php echo $this->url(array(), 'sitepage_session_payment', true) ?>">
			<input type="hidden" name="page_id_session" id="page_id_session" />
	</form>


<script type="text/javascript">
  function submitSession(id){
    
    document.getElementById("page_id_session").value=id;
    document.getElementById("setSession_form").submit();
  }
</script>

<?php $row = Engine_Api::_()->getDbTable('searchformsetting', 'seaocore')->getFieldsOptions('sitepage', 'category_id');
if(!empty($row->display)):
?>
<script type="text/javascript">
  var form;

  var subcategoryies = function(category_id, sub, subcatname, subsubcat)
  { 
	  if(scriptJquery('#filter_form').length) {
	    form=scriptJquery('#filter_form');
	  } else if(scriptJquery('#filter_form_category').length){
			form=scriptJquery('#filter_form_category');
		}

    if(scriptJquery('#category_id').length && form.find('#category_id').length){
      form.find('#category_id').val('<?php echo $this->category_id?>');
    }
    if(scriptJquery('#subcategory_id').length && form.find('#subcategory_id').length){
      form.find('#subcategory_id').val('<?php echo $this->subcategory_id?>');
    }
    if(scriptJquery('#subsubcategory_id').length && form.find('#subsubcategory_id').length){
      form.find('#subsubcategory_id').val('<?php echo $this->subsubcategory_id?>');
    }
    if (category_id != '') {
        form.find('#category_id').val(category_id);
      } else {
        form.find('#category_id').val(''); 
        form.find('#category').val(''); 
      }

    if(category_id != 0) {
      if(sub == '')
      subsubcat = 0;
      changesubcategory(sub, subsubcat);
    }

  	var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitepage_general', true);?>';
    en4.core.request.send(scriptJquery.ajax({
      url : url,
      dataType : 'json',
      data : {
        format : 'json',
        category_id_temp : category_id
      },
      success : function(responseJSON) {
      	clear('subcategory_id');
        var  subcatss = responseJSON.subcats;
        addOption(document.getElementById('subcategory_id')," ", '0');
        for (i=0; i< subcatss.length; i++) {
          addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
          document.getElementById('subcategory_id').value = sub;
          form.find('#subcategory').val(document.getElementById('subcategory_id').value);
        	form.find('#categoryname').val(subcatss[i]['categoryname_temp']);
          form.find('#category').val(category_id);
          form.find('#subcategory_id').val(document.getElementById('subcategory_id').value);
          if(form.find('#subsubcategory').length) {
            form.find('#subsubcategory').val(subsubcat);
          }
          if(form.find('#subsubcategory_id')) {
            form.find('#subsubcategory_id').val(subsubcat);
          }
        }

        if(subcatss.length == 0) {
	      	form.find('#categoryname').val(0);
        }

        if(category_id == 0) {
          clear('subcategory_id');
          clear('subsubcategory_id');
          document.getElementById('subcategory_id').style.display = 'none';
          document.getElementById('subcategory_id-label').style.display = 'none';
          document.getElementById('subsubcategory_id').style.display = 'none';
          document.getElementById('subsubcategory_id-label').style.display = 'none';
        }
      }
    }));
  };
      var changesubcategory = function(subcatid, subsubcat)
		{
			var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitepage_general', true);?>';
   		var request = scriptJquery.ajax({
		    url : url,
        dataType : 'json',
		    data : {
		      format : 'json',
		      subcategory_id_temp : subcatid
				},
		    success : function(responseJSON) {
		    	clear('subsubcategory_id');
		    	var  subsubcatss = responseJSON.subsubcats;
		      addSubOption(document.getElementById('subsubcategory_id')," ", '0');
          for (i=0; i< subsubcatss.length; i++) {
            addSubOption(document.getElementById('subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
            document.getElementById('subsubcategory_id').value = subsubcat;
            if(form.find('#subsubcategory_id').length)
              form.find('#subsubcategory_id').val(document.getElementById('subsubcategory_id').value);
            if(form.find('#subsubcategory'))
              form.find('#subsubcategory').val(document.getElementById('subsubcategory_id').value);
            if(document.getElementById('subsubcategory_id')) {
              document.getElementById('subsubcategory_id').value = subsubcat;
            }
          }

          if(subcatid == 0) {
            clear('subsubcategory_id');
            if(document.getElementById('subsubcategory_id-label'))
            document.getElementById('subsubcategory_id-label').style.display = 'none';
          }
		    }
			});
      en4.core.request.send(request);
		};
        function addSubOption(selectbox,text,value )
    {
      var optn = document.createElement("OPTION");
      optn.text = text;
      optn.value = value;
      if(optn.text != '' && optn.value != '') {
        document.getElementById('subsubcategory_id').style.display = 'block';
         if(document.getElementById('subsubcategory_id-wrapper'))
          document.getElementById('subsubcategory_id-wrapper').style.display = 'block';
         if(document.getElementById('subsubcategory_id-label'))
          document.getElementById('subsubcategory_id-label').style.display = 'block';
        selectbox.options.add(optn);
      } else {
        document.getElementById('subsubcategory_id').style.display = 'none';
         if(document.getElementById('subsubcategory_id-wrapper'))
          document.getElementById('subsubcategory_id-wrapper').style.display = 'none';
         if(document.getElementById('subsubcategory_id-label'))
          document.getElementById('subsubcategory_id-label').style.display = 'none';
        selectbox.options.add(optn);
      }
    }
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
      document.getElementById('subcategory_id').style.display = 'block';
      document.getElementById('subcategory_id-label').style.display = 'block';
      selectbox.options.add(optn);
    } 
    else {
      document.getElementById('subcategory_id').style.display = 'none';
      document.getElementById('subcategory_id-label').style.display = 'none';
      selectbox.options.add(optn);
    }
  }	
  

  var cat = '<?php echo $this->category_id ?>';

  if(cat != '') {
    var sub = '<?php echo $this->subcategory_id; ?>';
    var subcatname = '<?php echo $this->subcategory_name; ?>';
    var subsubcat = '<?php echo $this->subsubcategory_id; ?>';
    subcategoryies(cat, sub, subcatname,subsubcat);
  }
  
  function show_subcat(cat_id) 
  {		

    if(document.getElementById('subcat_' + cat_id)) {
      if(document.getElementById('subcat_' + cat_id).style.display == 'block') {		
        document.getElementById('subcat_' + cat_id).style.display = 'none';
        document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/icons/plus16.gif';
      } 
      else if(document.getElementById('subcat_' + cat_id).style.display == '') {			
        document.getElementById('subcat_' + cat_id).style.display = 'none';
        document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/icons/plus16.gif';
      }
      else {			
        document.getElementById('subcat_' + cat_id).style.display = 'block';
        document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/icons/minus16.gif';
      }		
    }
  }
  
</script>

<?php endif;?>
