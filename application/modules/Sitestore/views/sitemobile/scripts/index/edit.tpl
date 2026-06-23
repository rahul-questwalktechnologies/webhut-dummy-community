<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<?php if(!empty($this->sitestoreurlenabled) && !empty($this->show_url) && !empty($this->edit_url)):?>
	<script type="text/javascript">

		window.addEventListener('DOMContentLoaded', function() { 
		ShowUrlColumn("<?php echo $this->store_id; ?>");
		});

    sm4.core.language.addData({
      "Check Availability":"<?php echo $this->string()->escapeJavascript($this->translate("Check Availability"));?>"
   });

	//<![CDATA[
		window.addEventListener('load', function()
		{
			scriptJquery('#store_url_address').html(scriptJquery('#store_url_address').innerHTML.replace('STORE-NAME', '<span id="store_url_address_text">STORE-NAME</span>'));
			scriptJquery('#short_store_url_address').html(scriptJquery('#short_store_url_address').innerHTML.replace('STORE-NAME', '<span id="short_store_url_address_text">STORE-NAME</span>'));

			scriptJquery('#store_url').on('keyup', function()
			{
				var text = 'STORE-NAME';
				if( this.value != '' )
				{
					text = this.value;
				}
				scriptJquery('#store_url_address_text').html(text);
        scriptJquery('#short_store_url_address_text').html(text);
			});
			// trigger on store-load
			if (scriptJquery('#store_url').length)
					scriptJquery('#store_url').fireEvent('keyup');
		});
	//]]>
	</script>
<?php endif;?>

<?php if (empty($this->is_ajax)) : ?>
<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>

	<div class="layout_middle">
		<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/edit_tabs.tpl'; ?>
		<?php
		?>
		<?php
			/* Include the common user-end field switching javascript */
			echo $this->partial('_jsSwitch.tpl', 'fields', array(
				//'topLevelId' => (int) @$this->topLevelId,
				//'topLevelValue' => (int) @$this->topLevelValue
			))
		?>

		<div class="sitestore_edit_content">
			<div class="sitestore_edit_header">
			  <?php echo $this->htmlLink(Engine_Api::_()->sitestore()->getHref($this->sitestore->store_id, $this->sitestore->owner_id, $this->sitestore->getSlug()),$this->translate('View Store')) ?>
				<h3><?php echo $this->translate('Dashboard: ').$this->sitestore->title; ?></h3>
			</div>
			<div id="show_tab_content">
		<?php endif; ?>

<?php  echo $this->form->render(); ?>
<?php if (empty($this->is_ajax)) : ?>	
	    </div>
	  </div>	
  </div>
<?php endif; ?>


<script type="text/javascript">
  if(scriptJquery('#subcategory_id-wrapper').length)
    scriptJquery('#subcategory_id-wrapper').css( 'display', 'block' );
  if(scriptJquery('#subcategory_id-label').length)
    scriptJquery('#subcategory_id-label').css( 'display', 'block' );
  if(scriptJquery('#subsubcategory_id-wrapper').length)
    scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'block' );
  if(scriptJquery('#subsubcategory_id-label').length)
    scriptJquery('#subsubcategory_id-label').css( 'display', 'block' );
		var subcatid = '<?php echo $this->subcategory_id; ?>';

  var submitformajax = 0;
	var show_subcat = 1;
	<?php if (!Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.category.edit', 0) && !empty($this->sitestore->category_id)) :?>
		 show_subcat = 0;
	<?php endif;	?>
	
	  sm4.core.runonce.add(function()
	  {
       checkDraft();
    scriptJquery('#tags').selectize({
      maxItems: 10,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('controller' => 'tag', 'action' => 'suggest'), 'default', true) ?>',
          data: { value: query },
          success: function (transformed) {
            callback(transformed);
          },
          error: function () {
            callback([]);
          }
        });
      }
    });
	  });
	  var subcategory = function(category_id, subcatid, subcatname,subsubcatid)
		{
      changesubcategory(subcatid, subsubcatid);
			if(scriptJquery('##buttons-wrapper')) {
		  	scriptJquery('##buttons-wrapper').css('display','none');
			}
			if(subcatid == '')
			if(scriptJquery('##subcategory_id-wrapper'))
			scriptJquery('##subcategory_id-wrapper').css('display','block');
      
			var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitestore_general', true);?>';
			sm4.core.request.send(scriptJquery.ajax({      	
		    url : url,
		    data : {
		      format : 'json',
		      category_id_temp : category_id
				},
		    success : function(responseJSON) { 
		    	if(scriptJquery('##buttons-wrapper')) {
				  	scriptJquery('##buttons-wrapper').css('display','block');
					}
		    	clear('subcategory_id');
		    	var  subcatss = responseJSON.subcats;
		      addOption(scriptJquery('#subcategory_id')[0]," ", '0');
          for (i=0; i< subcatss.length; i++) {
            addOption(scriptJquery('#subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
            if(show_subcat == 0) {
              if(scriptJquery('#subcategory_id').length)
              scriptJquery('#subcategory_id').attr('disabled' , 'disabled');
              if(scriptJquery('#subsubcategory_id').length)
              scriptJquery('#subsubcategory_id').attr('disabled' , 'disabled');
            }
            if(scriptJquery('#subcategory_id').length) {
              scriptJquery('#subcategory_id').val(subcatid);
            }
          }
						
          if(category_id == 0) {
            clear('subcategory_id');
            if(scriptJquery('#subcategory_id').length)
            scriptJquery('#subcategory_id').css( 'display', 'none' );
            if(scriptJquery('#subcategory_id-label').length)
            scriptJquery('#subcategory_id-label').css( 'display', 'none' );
          }
		    }
			  }), {
          "force":true
        });
		};

    var changesubcategory = function(subcatid, subsubcatid)
		{
			if(scriptJquery('##buttons-wrapper')) {
		  	scriptJquery('##buttons-wrapper').css('display' ,'none');
			}
			if(subsubcatid == '')
			if(scriptJquery('#subsubcategory_id-wrapper').length)
			scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'block' );
			var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitestore_general', true);?>';
   		var request = scriptJquery.ajax({
		    url : url,
		    data : {
		      format : 'json',
		      subcategory_id_temp : subcatid
				},
		    success : function(responseJSON) {
		    	if(scriptJquery('##buttons-wrapper')) {
				  	scriptJquery('#3buttons-wrapper').css('display', 'block');
					}
		    	clear('subsubcategory_id');
		    	var  subsubcatss = responseJSON.subsubcats;          
		      addSubOption(scriptJquery('#subsubcategory_id')," ", '0');
          for (i=0; i< subsubcatss.length; i++) {
           
            addSubOption(scriptJquery('#subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
            if(scriptJquery('#subsubcategory_id').length) {
              scriptJquery('#subsubcategory_id').val(subsubcatid);
            }
          }
		    }
			});
		};

		function clear(ddName)
		{ 
			if(document.getElementById(ddName)) {
			   for (var i = (document.getElementById(ddName).options.length-1); i >= 0; i--) 
			   { 
			      document.getElementById(ddName).options[ i ]=null; 			      
			   } 
			}
		}
		function addOption(selectbox,text,value )
		{
			var optn = document.createElement("OPTION");
			optn.text = text;
			optn.value = value;			
			if(optn.text != '' && optn.value != '') {
				if(scriptJquery('#subcategory_id').length)
				scriptJquery('#subcategory_id').css( 'display', 'block' );
				if(scriptJquery('#subcategory_id-label').length)
				scriptJquery('#subcategory_id-label').css( 'display', 'block' );
				selectbox.options.add(optn);
			} 
			else {
				if(scriptJquery('#subcategory_id').length)
				scriptJquery('#subcategory_id').css( 'display', 'none' );
				if(scriptJquery('#subcategory_id-label').length)
				scriptJquery('#subcategory_id-label').css( 'display', 'none' );
				selectbox.options.add(optn);
			}
		}
	
		var cat = '<?php echo $this->category_id ?>';
		if(cat != '') {		
			 subcatid = '<?php echo $this->subcategory_id; ?>';
       subsubcatid = '<?php echo $this->subsubcategory_id; ?>';
			 var subcatname = '<?php echo $this->subcategory_name; ?>';			 
			 subcategory(cat, subcatid, subcatname,subsubcatid);
		}

		window.addEventListener('DOMContentLoaded', function() {      
			//var e4 = scriptJquery('#store_url_msg-wrapper');
			if(scriptJquery('#store_url_msg-wrapper').length)
			scriptJquery('#store_url_msg-wrapper').css('display', 'none');
		});

  function checkDraft(){
    if(scriptJquery('#draft').length){
      if(scriptJquery('#draft').val()==0) {
        scriptJquery("#search-wrapper").css( 'display', 'none' );
        scriptJquery("#search").attr('checked',false);
      } else{
        scriptJquery("#search-wrapper").css( 'display', 'block' );
        scriptJquery("#search").attr('checked',true);
      }
    }
  }


    function addSubOption(selectbox,text,value )
    {
      var optn = document.createElement("OPTION");
      optn.text = text;
      optn.value = value;
      if(optn.text != '' && optn.value != '') {
        scriptJquery('#subsubcategory_id').css( 'display', 'block' );
         if(scriptJquery('#subsubcategory_id-wrapper').length)
          scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'block' );
         if(scriptJquery('#subsubcategory_id-label').length)
          scriptJquery('#subsubcategory_id-label').css( 'display', 'block' );
        selectbox.options.add(optn);
      } else {
        scriptJquery('#subsubcategory_id').css( 'display', 'none' );
         if(scriptJquery('#subsubcategory_id-wrapper').length)
          scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );
         if(scriptJquery('#subsubcategory_id-label').length)
          scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
        selectbox.options.add(optn);
      }

    }
</script>
