<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formModtitle.tpl 2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

		echo '
		<div id="subcategory_backgroundimage"> </div>
		<div id="title-wrapper" class="form-wrapper">
		<div id="title-label" class="form-label">
		<label for="title" class="required">'. ($this->translate("Select Content")). '</label>
		</div>
		<div id="title-element" class="form-element">
		<select name="title" id="title" onchange="resourceData(this.value)">

		</select>
		</div>
		</div>';

		$title = $this->translate('Example Ad Title');
		$body = $this->translate('Example ad body text.');
		?>

		<script type="text/javascript">

			window.addEventListener('urlfields', function() {

				// var is_type = document.getElementById('cmd_ad_type').value; 
				var is_format = document.getElementById('cmd_ad_format').value; 
				var urlfields = scriptJquery(".ads_url");
				
				urlfields.each(function(field, i) {
					i.parentNode.parentNode.style.display = 'none';
				});

				document.getElementById('web_name').disabled = 'disabled';
				document.getElementById('web_url-wrapper').style.display = 'none'; 
				document.getElementById('web_icon-wrapper').style.display = 'none'; 
				document.getElementById('web_name-wrapper').style.display = 'none'; 
			    document.getElementById('title-wrapper').style.display = 'none';
			    if(document.getElementById('is_edit_content').value != 0){
			    	document.getElementById('title-wrapper').style.display = 'block';
			    }

	});

	
	var subcontent = function( module_type )
	{
		if( document.getElementById('validation_subtitle') ) {
			document.getElementById('title-element').removeChild(document.getElementById('validation_subtitle'));
		}

		if( document.getElementById('validation_title') ) {
			document.getElementById('create_feature-element').removeChild(document.getElementById('validation_title'));
		}

		if(document.getElementById('validation_subtitle')) {
			document.getElementById('validation_subtitle').innerHTML = '';
		}
		document.getElementById('title-wrapper').style.display = 'none';
		if( module_type != 0 ) {
			document.getElementById('title-wrapper').style.display = 'block';
			document.getElementById('subcategory_backgroundimage').style.display = 'block';
			document.getElementById('title').style.display = 'none';
			document.getElementById('title-label').style.display = 'none';
			document.getElementById('subcategory_backgroundimage').innerHTML = '<div class="form-wrapper"><div class="form-label">&nbsp;</div><div class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif" /></div></div>';

			en4.core.request.send(scriptJquery.ajax({
				url : en4.core.baseUrl + 'sitead/display/contenttype?resource_type=' + module_type,
				dataType : 'json',
				data : {
					format : 'json'
				},
				success : function(responseJSON) {
					document.getElementById('subcategory_backgroundimage').style.display = 'none';
					clear('title');

					var  subcatss = responseJSON.resource_string;
					if( subcatss == '' ) {
						document.getElementById('title-label').style.display = 'inline-block';
						if(document.getElementById('validation_subtitle')) {					
							document.getElementById('validation_subtitle').innerHTML ="<?php echo $this->string()->escapeJavascript($this->translate('You have not created any content of this type.')); ?>";
						}else {
							var div_cads_body = document.getElementById("title-element");
							var myElement = document.createElement("p");
							myElement.innerHTML = "<?php echo $this->string()->escapeJavascript($this->translate("You have not created any content of this type.")); ?>";
							myElement.setAttribute("class", "error");
							myElement.id = "validation_subtitle";
							div_cads_body.appendChild(myElement);
						}
						resetcontent();
					}else {
						if(document.getElementById('validation_subtitle')) {
							document.getElementById('validation_subtitle').innerHTML = '';
						}
						// document.getElementById('subtitle_string').value = subcatss;
						addOption(document.getElementById('title')," ", '0');
						for (i=0; i< subcatss.length; i++) {
							addOption(document.getElementById('title'), subcatss[i]['title'], subcatss[i]['id']);
						}
					}
					
				}
			}));
		}else {
			document.getElementById('title-wrapper').style.display = 'none';
			resetcontent();
		}
	};

	function resetcontent()
	{
		
		document.getElementById('web_name').value = ''; // set responce label for form submit title.
		document.getElementById('web_url').value = 'http://'; // set responce page url for form submit url.
		document.getElementById('ad_name').innerHTML = '<a href="">' + '<?php echo $this->string()->escapeJavascript($title) ?>' + '</a>'; // set responce title for preview title.
		document.getElementById('ad_icon').innerHTML = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitead/externals/images/blankImage.png" alt=" " />'; // set responce photo for preview photo.
		// document.getElementById('resource_image').value = ''; // set responce for Hidden element - image id
		document.getElementById('resource_type').value = ''; // set responce for Hidden element - resource_type
		document.getElementById('resource_id').value = ''; // set responce for Hidden element - resource_id
		scriptJquery(".ads_url").each(function(i, field) {
			field.value = '';
		});
	}

	var resourceData = function( resource_id )
	{ 

			if( document.getElementById('validation_subtitle') ) {
				document.getElementById('title-element').removeChild(document.getElementById('validation_subtitle'));
			}

			if(document.getElementById('validation_subtitle')) {
				document.getElementById('validation_subtitle').innerHTML = '';
			}
		// Condition: If selection from 'Select Content' drop down is empty then reset all values. 
		if( resource_id != 0 )
		{
			// When select any content from drop down then show loder image in preview side.
			document.getElementById('ad_name').innerHTML='<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitead/externals/images/loader.gif" alt="">';
			document.getElementById('ad_icon').innerHTML = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitead/externals/images/blankImage.png" alt=" " />';
			document.getElementById('ad_icon').style.display='block';
			var resource_type = document.getElementById('create_feature').value;
			en4.core.request.send(scriptJquery.ajax({     	
				url : en4.core.baseUrl + 'sitead/display/resourcecontent?resource_type=' + resource_type + '&resource_id=' + resource_id,
				dataType : 'json',
				data : {
					format : 'json'
				},
				success : function(responseJSON) {
					document.getElementById('web_name').setAttribute('class', 'disabled_title');
					document.getElementById('web_name').value = responseJSON.title; // set responce label for form submit title.
					document.getElementById('web_url').value = responseJSON.page_url;// set responce page url for form submit url.
					document.getElementById('ad_name').innerHTML = responseJSON.preview_title; // set responce title for preview title.
                    document.getElementById('content_title').value = responseJSON.title;
					document.getElementById('ad_icon').innerHTML = responseJSON.photo; // set responce photo for preview photo.
					//document.getElementById('resource_image').value = responseJSON.photo; // set responce for Hidden element - image id
					document.getElementById('resource_type').value = responseJSON.resource_type; // set responce for Hidden element - resource_type
					document.getElementById('resource_id').value = responseJSON.id; // set responce for Hidden element - resource_id
					document.getElementById('content_page').value = 1;
					document.getElementById('imageenable').value = 1;
					document.getElementById('photo_id_filepath').value = responseJSON.photo_id_filepath;
					scriptJquery(".ads_url").each(function(i, field) {
						field.value = responseJSON.page_url;
					});

					if( document.getElementById('validation_web_name') ) {
						document.getElementById('web_name-element').removeChild(document.getElementById('validation_web_name'));
					}
					if( document.getElementById('validation_web_icon') ) {
						document.getElementById('web_icon-element').removeChild(document.getElementById('validation_web_icon'));
					}
				}
			}));
		}else {
			resetcontent();
		}
	}

	function clear(ddName)
	{
		for (var i = (document.getElementById(ddName).options.length-1); i >= 0; i--) 
		{ 
			document.getElementById(ddName).options[ i ]=null; 
		} 
	}


	function addOption( selectbox, text, value )
	{
		var optn = document.createElement("OPTION");
		optn.text = text;
		optn.value = value;

		if(optn.text != '' && optn.value != '') {
			document.getElementById('title').style.display = 'block';
			document.getElementById('title-label').style.display = 'inline-block';
			selectbox.options.add(optn);
		} else {
			document.getElementById('title').style.display = 'none';
			document.getElementById('title-label').style.display = 'none';
			selectbox.options.add(optn);
		}
	}
</script>