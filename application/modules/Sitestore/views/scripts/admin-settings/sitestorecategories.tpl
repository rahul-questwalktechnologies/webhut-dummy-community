 <?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: sitestorecategories.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $this->tinyMCESEAO()->addJS();?>

<script type="text/javascript">
	var previewFileForceOpen;
	var previewFile = function(event)
	{
		event = new Event(event);
		element = scriptJquery(event.target).parents('.admin_file').find('.admin_file_preview');

    //Ignore ones with no preview
    if( !element || element.children().length < 1 ) {
    	return;
    }

    if( event.type == 'click' ) {
    	if( previewFileForceOpen ) {
    		previewFileForceOpen.css('display', 'none');
    		previewFileForceOpen = false;
    	} else {
    		previewFileForceOpen = element;
    		previewFileForceOpen.css('display', 'block');
    	}
    }
    if( previewFileForceOpen ) {
    	return;
    }

    var targetState = ( event.type == 'mouseover' ? true : false );
    element.css('display', (targetState ? 'block' : 'none'));
   }

   window.addEventListener('load', function() {
   	scriptJquery('.categories-image-preview')
   	.on('click', previewFile)
   	.on('mouseout', previewFile)
   	.on('mouseover', previewFile);

   	scriptJquery('.admin_file_preview').click(previewFile);
   });
  </script>
  <?php $baseurl = Zend_Controller_Front::getInstance()->getBaseUrl(); ?>
  <iframe id='ajaxframe' name='ajaxframe' style='display: none;' src='javascript:false;'></iframe>

  <h2 class="fleft"><?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin'); ?></h2>


  <?php if (engine_count($this->navigation)): ?>
  	<div class='seaocore_admin_tabs clr'>
  		<?php
    // Render the menu
    //->setUlClass()
  		echo $this->navigation()->menu()->setContainer($this->navigation)->render()
  		?>
  	</div>
  <?php endif; ?>
  <div class='tabs'>
  	<ul class="navigation">
  		<li class="active">
  			<?php echo $this->htmlLink(array('route'=>'admin_default','module'=>'sitestore','controller'=>'settings','action'=>'sitestorecategories'), $this->translate('Stores'), array())
  			?>
  		</li>
  		<li>
  			<?php
  			echo $this->htmlLink(array('route'=>'admin_default','module'=>'sitestoreproduct','controller'=>'settings','action'=>'categories'), $this->translate('Products'), array())
  			?>
  		</li>
  	</ul>
  </div>
  <div class='clear settings'>
  	<!--  <div class='global_form'> -->
  		<h3><?php echo $this->translate("Store Categories") ?></h3>
  		<div>
  			<h4 class="description"><?php echo $this->translate("Below, you can add and manage the various categories, sub-categories and 3%s level categories for the stores on your site. Sub-categories are very useful as they allow you to further categorize and organize the stores on your site beyond the superficial categories.","<sup>rd</sup>") ?></h4>
  		</div>
  		<div class="clr mtop10">
  			<div class="sitestore_categories_left fleft"> 
  				<a class="buttonlink seaocore_icon_add" href="<?php echo $this->url(array('module' => 'sitestore', 'controller' => 'settings', 'action' => 'sitestorecategories', 'category_id' => 0, 'perform' => 'add'), "admin_default", true); ?>"><?php echo $this->translate("Add Category"); ?></a>
  				<br />
  				<div id='categories' class="admin_sitestore_categories">
  					<!--{section name=cat_loop loop=$categories}-->
  					<?php foreach ($this->categories as $value): ?>
  						<div id="cat_<?php echo $value['category_id']; ?>" class="admin_sitestore_cat">
  							<input type="hidden" id="cat_<?php echo $value['category_id']; ?>_input_count" value="<?php echo $value["count"] ?>">
  							<?php $category_name = $this->translate($value['category_name']); ?>
  							<?php $url = $this->url(array('module' => 'sitestore', 'controller' => 'settings', 'action' => 'sitestorecategories', 'category_id' => $value['category_id'], 'perform' => 'edit'), "admin_default", true); ?>

  							<?php $link = "<a href='$url' title='$category_name' id='cat_" . $value['category_id'] . "_title' >" . $category_name . "</a>"; ?>

  							<div class="sitestore_cat">
  								<a href="javascript:void(0);" onclick="showsubcate(1,<?php echo $value['category_id']; ?>, 1);" id="hide_cate_<?php echo $value['category_id']; ?>" title="<?php echo $this->translate('Collapse'); ?>" class="sitestore_cat_showhide"><img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/minus.png' border='0' /></a>
  								<a href="javascript:void(0);" onclick="showsubcate(2,<?php echo $value['category_id']; ?>, 1);" style="display:none;" id="show_cate_<?php echo $value['category_id']; ?>" title="<?php echo $this->translate('Expand'); ?>" class="sitestore_cat_showhide"><img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/plus.png' border='0' /></a>
  								<img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/folder_open_yellow.gif' border='0' class='sitestore_cat_handle' />
  								<div class="sitestore_cat_det <?php if ($this->category_id == $value['category_id']): ?> sitestore_cat_selected <?php endif; ?>">
  									<span class="sitestore_cat_det_options">
  										[<?php echo $value["count"] ?>] | 

  										<a class="smoothbox" href="<?php echo $this->url(array('module' => 'sitestore', 'controller' => 'settings', 'action' => 'delete-category', 'category_id' => $value['category_id']), "admin_default", true); ?>" title="<?php echo $this->translate("Delete Category"); ?>"><?php echo $this->translate("Delete"); ?></a> 
  									</span>
  									<?php echo "<span class='sitestore_cat_det_name' id='cat_" . $value['category_id'] . "_span'>$link</span>" ?> 
  								</div>      
  								<?php $url = $this->url(array('module' => 'sitestore', 'controller' => 'settings', 'action' => 'sitestorecategories', 'category_id' => $value['category_id'], 'perform' => 'add'), "admin_default", true); ?>
  								<?php $subcate = $this->translate("Sub Categories") . " - <a href='$url'> " . $this->translate("[Add New]") . "</a>" ?>
  								<?php echo "<div class='sitestore_cat_new' id=subcate_admin_new_" . $value["category_id"] . ">$subcate</div>" ?>
  							</div>
  							<script type="text/javascript">

  								window.addEventListener('DOMContentLoaded', function() {
  									createSortable("treesubcats_<?php echo $value['category_id'] ?>", "img.handle_subcat_<?php echo $value['category_id']; ?>");
  								});

  							</script>
  							<div id="treesubcats_<?php echo $value['category_id']; ?>" class="sitestore_sub_cat_wrapper">
  								<?php foreach ($value['sub_categories'] as $subcategory): ?>
  									<div id="cat_<?php echo $subcategory['sub_cat_id']; ?>" class="sitestore_cat_list">
  										<input type="hidden" id="cat_<?php echo $subcategory['sub_cat_id']; ?>_input_count" value="<?php echo $subcategory['count'] ?>">
  										<?php $subcatname = $this->translate($subcategory['sub_cat_name']); ?>
  										<?php $url = $this->url(array('module' => 'sitestore', 'controller' => 'settings', 'action' => 'sitestorecategories', 'category_id' => $subcategory["sub_cat_id"], 'perform' => 'edit'), "admin_default", true); ?>
  										<?php $subcats = "<a href='$url' title='$subcatname' id='cat_" . $subcategory["sub_cat_id"] . "_title'>$subcatname</a>" ?>
  										<div class="sitestore_cat">
  											<a href="javascript:void(0);" onclick="showsubcate(1, <?php echo $subcategory['sub_cat_id'] ?>, '2');" id="treehide_cate_<?php echo $subcategory['sub_cat_id']; ?>" title="<?php echo $this->translate('Collapse'); ?>" class="sitestore_cat_showhide"><img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/minus.png' border='0' /></a>
  											<a href="javascript:void(0);" onclick="showsubcate(2, <?php echo $subcategory['sub_cat_id'] ?>, '2');" style="display:none;" id="treeshow_cate_<?php echo $subcategory['sub_cat_id']; ?>" title="<?php echo $this->translate('Expand'); ?>" class="sitestore_cat_showhide"><img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/plus.png' border='0' /></a>
  											<?php echo "<img src='".$this->layout()->staticBaseUrl."application/modules/Sitestore/externals/images/folder_open_green.gif' border='0' class='sitepage_cat_handle handle_subcat_" . $value['category_id'] . "'>" ?>
  											<div class="sitestore_cat_det <?php if ($this->category_id == $subcategory['sub_cat_id']): ?> sitestore_cat_selected <?php endif; ?>">
  												<span class="sitestore_cat_det_options">[<?php echo $subcategory["count"] ?>] | 

  													<a class="smoothbox" href="<?php echo $this->url(array('module' => 'sitestore', 'controller' => 'settings', 'action' => 'delete-category', 'category_id' => $subcategory['sub_cat_id']), "admin_default", true); ?>" title="<?php echo $this->translate("Delete Category"); ?>"><?php echo $this->translate("Delete"); ?></a>
  												</span>
  												<?php echo "<span class='sitestore_cat_det_name' id='cat_" . $subcategory["sub_cat_id"] . "_span'>$subcats</span>" ?>
  											</div>  
  											<?php $url = $this->url(array('module' => 'sitestore', 'controller' => 'settings', 'action' => 'sitestorecategories', 'category_id' => $subcategory['sub_cat_id']), "admin_default", true); ?>
  											<?php $treesubcate = $this->translate('3%s Level Category', "<sup>rd</sup>") . " - <a href='$url'> " . $this->translate("[Add New]") . "</a>" ?>
  											<?php $subcategory_id = $subcategory['sub_cat_id']; ?>
  											<?php echo "<div class='sitestore_cat_new' id=treesubcate_admin_new_" . $subcategory["sub_cat_id"] . ">$treesubcate</div>" ?> 
  										</div>

  										<script type="text/javascript">

  											window.addEventListener('DOMContentLoaded', function() {
  												createSortable("treesubsubcats_<?php echo $subcategory['sub_cat_id'] ?>", "img.handle_treesubcat_<?php echo $subcategory['sub_cat_id'] ?>");
  											});

  										</script>
  										<div id="treesubsubcats_<?php echo $subcategory['sub_cat_id']; ?>" class="sitestore_sub_cat_wrapper">
  											<?php if (isset($subcategory['tree_sub_cat'])): ?>
  												<?php foreach ($subcategory['tree_sub_cat'] as $treesubcategory): ?>
  													<div id="cat_<?php echo $treesubcategory['tree_sub_cat_id']; ?>" class="sitestore_cat_list">
  														<input type="hidden" id="cat_<?php echo $treesubcategory['tree_sub_cat_id']; ?>_input_count" value="<?php echo $treesubcategory['count'] ?>">
  														<?php $treesubcatname = $this->translate($treesubcategory['tree_sub_cat_name']); ?>
  														<?php $url = $this->url(array('module' => 'sitestore', 'controller' => 'settings', 'action' => 'sitestorecategories', 'category_id' => $treesubcategory["tree_sub_cat_id"], 'perform' => 'edit'), "admin_default", true); ?>
  														<?php $treesubcats = "<a href='$url' title='$treesubcatname' id='cat_" . $treesubcategory["tree_sub_cat_id"] . "_title'>$treesubcatname</a>" ?>
  														<div class="sitestore_cat">
  															<?php echo "<img src='".$this->layout()->staticBaseUrl."application/modules/Sitestore/externals/images/folder_open_blue.gif' border='0' class='sitestore_cat_handle handle_treesubcat_" . $subcategory['sub_cat_id'] . "'>" ?>
  															<div class="sitestore_cat_det <?php if ($this->category_id == $treesubcategory['tree_sub_cat_id']): ?> sitestore_cat_selected <?php endif; ?>">
  																<span class="sitestore_cat_det_options">[<?php echo $treesubcategory["count"] ?>] |

  																	<a class="smoothbox" href="<?php echo $this->url(array('module' => 'sitestore', 'controller' => 'settings', 'action' => 'delete-category', 'category_id' => $treesubcategory['tree_sub_cat_id']), "admin_default", true); ?>" title="<?php echo $this->translate("Delete Category"); ?>"><?php echo $this->translate("Delete"); ?></a>
  																</span>
  																<?php echo "<span class='sitestore_cat_det_name' id='cat_" . $treesubcategory["tree_sub_cat_id"] . "_span'>$treesubcats</span>" ?>
  															</div>
  														</div>
  													</div>
  												<?php endforeach; ?>
  											<?php endif; ?>
  										</div>
  									</div>
  								<?php endforeach; ?>
  							</div>          
  						</div>
  					<?php endforeach; ?>
  				</div>
  			</div>

  			<div class="sitestore_categories_right">
  				<div class='settings clr'>
  					<?php echo $this->form->render($this); ?>
  				</div>
  			</div>
  		</div>
  	</div>
  </div>
 </div>
</div>
</div>
</div>
</div>

<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function(){ 
		createSortable('categories', 'img.sr_sitestoreproduct_cat_handle'); 
	});

  //THIS FUNCTION CHANGES THE ORDER OF ELEMENTS
  function changeorder(sitestoreorder, divId) 
  {
  		// CUSTOM WORK STARTS FOR THRID LEVEL CATEGORY
  	divId = divId.replace('subsub', 'sub');
  	// CUSTOM WORK ENDS FOR THRID LEVEL CATEGORY
  	scriptJquery('#ajaxframe')[0].src = '<?php echo $this->url(array('module' => 'sitestore', 'controller' => 'settings', 'action' => 'sitestorecategories'), 'admin_default', true) ?>?task=changeorder&sitestoreorder='+sitestoreorder.toString()+'&divId='+divId;
  }

  function showsubcate(option, cate_id, level) {

  	if(level == 1) {
  		if(option == 1) {
  			scriptJquery('#subcate_admin_new_'+cate_id)[0].style.display = 'none';
  			scriptJquery('#subcats_'+cate_id)[0].style.display = 'none';
  			scriptJquery('#hide_cate_'+cate_id)[0].style.display = 'none';
  			scriptJquery('#show_cate_'+cate_id)[0].style.display = 'block';
  		} else if(option == 2) { 
  			scriptJquery('#subcate_admin_new_'+cate_id)[0].style.display = 'block';
  			scriptJquery('#subcats_'+cate_id)[0].style.display = 'block';
  			scriptJquery('#hide_cate_'+cate_id)[0].style.display = 'block';
  			scriptJquery('#show_cate_'+cate_id)[0].style.display = 'none';
  		}
  	} else if(level == 2) {
  		if(option == 1) {
  			scriptJquery('#treesubcate_admin_new_'+cate_id)[0].style.display = 'none';
  			scriptJquery('#treesubcats_'+cate_id)[0].style.display = 'none';
  			scriptJquery('#treehide_cate_'+cate_id)[0].style.display = 'none';
  			scriptJquery('#treeshow_cate_'+cate_id)[0].style.display = 'block';
  		} else if(option == 2) { 
  			scriptJquery('#treesubcate_admin_new_'+cate_id)[0].style.display = 'block';
  			scriptJquery('#treesubcats_'+cate_id)[0].style.display = 'block';
  			scriptJquery('#treehide_cate_'+cate_id)[0].style.display = 'block';
  			scriptJquery('#treeshow_cate_'+cate_id)[0].style.display = 'none';
  		}
  	}
  }


// strong, b, em, i, u, strike, sub, sup, p, div, pre, address, h1, h2, h3, h4, h5, h6, span, ol, li, ul, a, img, embed, br, hr
if(scriptJquery('#top_content').length)                                                  {
  <?php echo $this->tinyMCESEAO()->render(array('element_id' => '"top_content"',
      'language' => $this->language,
      'directionality' => $this->directionality,
      'upload_url' => $this->upload_url)); ?>
  }

  if(scriptJquery('#bottom_content').length)                                                  {
  <?php echo $this->tinyMCESEAO()->render(array('element_id' => '"bottom_content"',
      'language' => $this->language,
      'directionality' => $this->directionality,
      'upload_url' => $this->upload_url)); ?>
  }



</script>



<script type="text/javascript">
	function createSortable(divId, handleClass) 
	{
		scriptJquery('#' + divId).sortable({
			handle: handleClass,
			update: function(event, ui) {
				const serial = [];
				scriptJquery('#' + divId).children().each(function() {
					serial.push(this.id)
				});
				changeorder(serial, divId); 
			}
		});
	}

	window.addEventListener('DOMContentLoaded', function(){ createSortable('categories', 'img.handle_cat');
		createSortable('categories', 'img.sitestore_cat_handle ');
	});
  // THIS FUNCTION ADDS A CATEGORY INPUT TO THE STORE
  function addcat() 
  {
  	var catarea = scriptJquery('#categories');
  	var newdiv = document.createElement('div');
  	newdiv.id = 'cat_new';
  	newdiv.className="admin_sitestore_cat";
  	newdiv.innerHTML ='<div><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/folder_open_yellow.gif" border="0" class="sitestore_subcat_handle handle_cat"><span id="cat_new_span"><input type="text" id="cat_new_input" maxlength="100" onBlur="savecat(\'new\', \'\', \'\',\'\')" onkeypress="return noenter_cat(\'new\', event)"></span></div>';
  	catarea.appendChild(newdiv);
  	var catinput = scriptJquery('#cat_new_input');
  	catinput.focus();
  }

  // THIS FUNCTION RUNS THE APPROPRIATE SAVING ACTION
  function savecat(catid, oldcat_title, cat_dependency, subcat_dependency)
  {
  	var catinput = scriptJquery('#cat_'+catid+'_input'); 
  	if(catinput.value == "" && catid == "new") {    
  		removecat(catid);
  	} 
  	else if(catinput.value == "" && catid != "new") {
  		var show_delete_category_message = '';      
  		if(cat_dependency == 0) {
  			<?php //if(!Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestorereview')):?>
         // show_delete_category_message = '<?php //echo $this->string()->escapeJavascript($this->translate("Are you sure you want to delete this category? NOTE: If you are deleting a main category, all subcategories and 3rd level categories will be deleted as well. Store profile category can also affected after deleting this category !"));?>';
         Smoothbox.open('<?php echo $baseurl ?>' +'/admin/sitestore/settings/mapping-category/catid/'+catid+'/cat_dependency/'+cat_dependency+'/cat_title/'+encodeURIComponent(catinput.value)+'/subcat_dependency/'+subcat_dependency+'/oldcat_title/'+oldcat_title);
         <?php //else:?>
          //show_delete_category_message = '<?php //echo $this->string()->escapeJavascript($this->translate("Are you sure you want to delete this category? NOTE: If you are deleting a main category, all subcategories and 3rd level categories will be deleted as well. Store profile category and Review category mapping can also affected after deleting this category !"));?>';
          <?php //endif;?>
         } else {
         	if(cat_dependency != '0' && subcat_dependency == 0) {
         		show_delete_category_message = '<?php echo $this->string()->escapeJavascript($this->translate("Are you sure you want to delete this subcategory? NOTE: If you are deleting a subcategory then all the corresponding 3rd level categories will be deleted as well. Store profile subcategory can also affected after deleting this subcategory !"));?>';
         	}
         	else {
         		show_delete_category_message = '<?php echo $this->string()->escapeJavascript($this->translate("Are you sure you want to delete this 3rd level category?"));?>';
         	}
         	if(confirm(show_delete_category_message) && cat_dependency != '0') {
         		scriptJquery('#ajaxframe').src = '<?php echo $baseurl ?>'+'/admin/sitestore/settings/sitestorecategories?task=savecat&cat_id='+catid+'&cat_dependency='+cat_dependency+'&cat_title='+encodeURIComponent(catinput.value)+'&subcat_dependency='+subcat_dependency;
         	} else {
         		savecat_result(catid, catid, oldcat_title, subcat_dependency);
         	}
         }
        } 
        else {    
        	scriptJquery('#ajaxframe').src = '<?php echo $baseurl ?>'+'/admin/sitestore/settings/sitestorecategories?task=savecat&cat_id='+catid+'&cat_dependency='+cat_dependency+'&cat_title='+encodeURIComponent(catinput.value)+'&subcat_dependency='+subcat_dependency;
        }
       }
  // THIS FUNCTION REMOVES A CATEGORY FROM THE STORE
  function removecat(catid) {
  	var catdiv = scriptJquery('#cat_'+catid); 
  	var catarea = catdiv.parentNode;
  	catarea.removeChild(catdiv);
  	window.location.href='<?php echo $baseurl ?>'+'/admin/sitestore/settings/sitestorecategories';
  }

  function savecat_result(old_catid, new_catid, cat_title, cat_dependency, subcat_dependency)
  {
  	var count;
  	if(scriptJquery('#cat_'+old_catid+'_input_count') == null) {
  		count = 0;
  	} 
  	else {
  		count = scriptJquery('#cat_'+old_catid+'_input_count').val();
  	}
  	var catinput = scriptJquery('#cat_'+old_catid+'_input'); 
  	var catspan = scriptJquery('#cat_'+old_catid+'_span'); 
  	var catdiv = scriptJquery('#cat_'+old_catid); 
  	catdiv.id = 'cat_'+new_catid;
  	catspan.id = 'cat_'+new_catid+'_span';
  	catspan.innerHTML = '<a href="javascript:editcat(\''+new_catid+'\', \''+cat_dependency+'\', \''+count+'\');" id="cat_'+new_catid+'_title">'+cat_title+'</a>';
  	catspan.innerHTML =   catspan.innerHTML + " [" + count + "]";
  	if(old_catid == 'new') {
  		if(cat_dependency == 0) {
  			catdiv.innerHTML += '<div class="sitestore_add_new_cat"><?php echo $this->translate('Sub Categories')?> - <a href="javascript:addsubcat(\''+new_catid+'\', \''+cat_dependency+'\');">[Add New]</a></div>';
  			var subcatdiv = document.createElement('div');
  			subcatdiv.id = 'subcats_'+new_catid;
  			subcatdiv.style.cssText = 'padding-left: 20px;';
  			catdiv.appendChild(subcatdiv);
  			createSortable('categories', 'img.handle_cat');
  		}
  		else if(subcat_dependency == 0 && cat_dependency!=0) {

  			catdiv.innerHTML += '<div class="sitestore_add_new_cat"><?php echo $this->translate('3%s Level Category', "<sup>rd</sup>")?> - <a href="javascript:addtreesubcat(\''+new_catid+'\', \''+cat_dependency+'\');">[Add New]</a></div>';
  			var treesubcatdiv = document.createElement('div');
  			treesubcatdiv.id = 'treesubcats_'+new_catid;
  			treesubcatdiv.style.cssText = 'padding-left: 20px;';
  			catdiv.appendChild(treesubcatdiv);
  			createSortable('categories', 'img.handle_cat');
  		}
  		else {
  			createSortable('subcats_'+cat_dependency, 'img.handle_subcat_'+cat_dependency);
  		}
  	}

  	window.location.href='<?php echo $baseurl ?>'+'/admin/sitestore/settings/sitestorecategories';
  }

  // THIS FUNCTION CHANGES THE ORDER OF ELEMENTS
  // function changeorder(sitestoreorder, divId) 
  // {
  //   scriptJquery('#ajaxframe').src = '<?php echo $baseurl ?>'+'/admin/sitestore/settings/sitestorecategories?task=changeorder&sitestoreorder='+sitestoreorder+'&divId='+divId;
  // }

  // THIS FUNCTION PREVENTS THE ENTER KEY FROM SUBMITTING THE FORM
  function noenter_cat(catid, e) 
  { 
  	if (window.event) keycode = window.event.keyCode;
  	else if (e) keycode = e.which;
  	if(keycode == 13) {
  		var catinput = scriptJquery('#cat_'+catid+'_input'); 
  		catinput.blur();
  		return false;
  	}
  }

  function addsubcat(catid, subcatdependency)
  {
  	var catarea = scriptJquery('#subcats_'+catid);
  	var newdiv = document.createElement('div');
  	newdiv.id = 'cat_new';
  	newdiv.style.cssText = 'padding-left: 20px;';
  	if(catarea.nextSibling) { 
  		var thisdiv = catarea.nextSibling;
  		while(thisdiv.nodeName != "DIV") { if(thisdiv.nextSibling) { thisdiv = thisdiv.nextSibling; } else { break; } }
  		if(thisdiv.nodeName != "DIV") { next_catid = "new"; } else { next_catid = thisdiv.id.substr(4); }
  	} else {
  		next_catid = 'new';
  	}
  	newdiv.innerHTML = '<div><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/folder_open_green.gif" border="0" class="sitestore_subcat_handle handle_subcat_'+catid+'"><span id="cat_new_span"><input type="text" id="cat_new_input" maxlength="100" onBlur="savecat(\'new\', \'\', \''+catid+'\', \''+subcatdependency+'\')" onkeypress="return noenter_cat(\'new\', event)"></span></span></div>';
  	catarea.appendChild(newdiv);
  	var catinput = scriptJquery('#cat_new_input');
  	catinput.focus();
  }

  function addtreesubcat(catid, subcat_dependancy)
  {
  	var catarea = scriptJquery('#treesubcats_'+catid);
  	var newdiv = document.createElement('div');
  	newdiv.id = 'cat_new';
  	newdiv.style.cssText = 'padding-left: 20px;';
  	if(catarea.nextSibling) {
  		var thisdiv = catarea.nextSibling;
  		while(thisdiv.nodeName != "DIV") { if(thisdiv.nextSibling) { thisdiv = thisdiv.nextSibling; } else { break; } }
  		if(thisdiv.nodeName != "DIV") { next_catid = "new"; } else { next_catid = thisdiv.id.substr(4); }
  	} else {
  		next_catid = 'new';
  	}
  	newdiv.innerHTML = '<div><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/folder_open_green.gif" border="0" class="sitestore_subcat_handle handle_treesubcat_'+catid+'"><span id="cat_new_span"><input type="text" id="cat_new_input" maxlength="100" onBlur="savecat(\'new\', \'\', \''+catid+'\', \''+catid+'\')" onkeypress="return noenter_cat(\'new\', event)"></span></span></div>';
  	catarea.appendChild(newdiv);
  	var catinput = scriptJquery('#cat_new_input');
  	catinput.focus();
  }

  function editcat(catid, cat_dependency, count, subcat_dependency)
  {
  	var catspan = scriptJquery('#cat_'+catid+'_span'); 
  	var cattitle = scriptJquery('#cat_'+catid+'_title');
  	var replacedcattitle = cattitle.innerHTML.replace(/'/g, "&amp;#039;");
  	var parsecattitle = replacedcattitle.replace(/"/g, "&amp;#039;");
  	catspan.innerHTML = '<input type="text" id="cat_'+catid+'_input" maxlength="100" onBlur="savecat(\''+catid+'\', \''+parsecattitle+'\', \''+cat_dependency+'\', \''+subcat_dependency+'\')" onkeypress="return noenter_cat(\''+catid+'\', event)" >' ;
  	catspan.innerHTML =   catspan.innerHTML + " [" + count + "]";
  	var catinput = scriptJquery('#cat_'+catid+'_input');
  	catinput.value=cattitle.innerHTML;
  	catinput.focus();     
  }
 </script> 
