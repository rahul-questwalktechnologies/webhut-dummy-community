<?php

/**
 * SocialEngineSolutions
 *
 * @category   Application_Blog
 * @package    Blog
 * @copyright  Copyright 2015-2016 SocialEngineSolutions
 * @license    http://www.socialenginesolutions.com/license/
 * @version    $Id: index.tpl 2016-07-23 00:00:00 SocialEngineSolutions $
 * @author     SocialEngineSolutions
 */

?>

<?php 
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Blog/externals/scripts/jquery-ui.js');
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'externals/jQuery/odering.js'); ?>

<?php if( count($this->navigation) ): ?>
<div class='tabs'>
  <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render(); ?>
</div>
<?php endif; ?>
<div class='admin-categories-form'>
  <div>
    <div class="admin-form-cont">
      <h3><?php echo $this->translate("Blog Entry Categories") ?> </h3>
      <p class="description"><?php echo $this->translate('BLOG_VIEW_SCRIPTS_ADMINSETTINGS_CATEGORIES_DESCRIPTION'); ?></p>
      <div class="admin-categories-add-form">
        <h4 class="bold"><?php echo $this->translate("Add New Category"); ?></h4>
        <form id="addcategory" method="post" enctype="multipart/form-data">
          <div class="admin-form-field" id="name-required">
            <div class="admin-form-field-label">
              <label for="tag-name"><?php echo $this->translate("Category Name"); ?></label>
            </div>
            <div class="admin-form-field-element">
              <input name="category_name" autocomplete="off" id="tag-name" type="text"  size="40" >
            </div>
          </div>
          <div class="admin-form-field">
            <div class="admin-form-field-label">
              <label for="parent"><?php echo $this->translate("Parent Category"); ?></label>
            </div>
            <div class="admin-form-field-element">
              <select name="parent" id="parent" class="postform">
                <option value="-1"><?php echo $this->translate("None"); ?></option>
                <?php foreach ($this->categories as $category): ?>
                  <?php if($category->category_id == 0) : ?>
                  <?php continue; ?>
                  <?php endif; ?>
                    <option class="level-0" value="<?php echo $category->category_id; ?>"><?php echo $category->category_name; ?></option>
                  <?php 
                    $subcategory = Engine_Api::_()->getDbtable('categories', 'blog')->getSubcategory(array('column_name' => "*", 'category_id' => $category->category_id));          
                    foreach ($subcategory as $subCategory):  
                  ?>
                  <option class="level-1" value="<?php echo $subCategory->category_id; ?>">&nbsp;&nbsp;&nbsp;<?php echo $subCategory->category_name; ?></option>
                <?php 
                  endforeach;
                  endforeach; 
                ?>
              </select>
            </div>
          </div>
          <div class="submit admin-form-field">
            <button type="button" id="submitaddcategory" class="upload_image_button button"><?php echo $this->translate("Add New Category"); ?></button>
          </div>
        </form>
        <div class="admin-categories-add-form-overlay" id="add-category-overlay" style="display:none"></div>
      </div>
      <div class="admin-categories-listing">
      	<div id="error-message-category-delete"></div>
        <form id="multimodify_form" method="post" onsubmit="return multiModify();">
          <table class='admin_table' style="width: 100%;">
            <thead>
              <tr>
                <th><input type="checkbox" onclick="selectAll()"  name="checkbox" /></th>
                <th><?php echo $this->translate("Category Name") ?></th>
                <th><?php echo $this->translate("Options") ?></th>
              </tr>
            </thead>
            <tbody>
              <?php foreach ($this->categories as $category): ?>
              <?php if($category->category_id == 0) : ?>
                <?php continue; ?>
              <?php endif; ?>
              <tr id="categoryid-<?php echo $category->category_id; ?>" data-id="<?php echo $category->category_id; ?>">
                <td><input type="checkbox" class="checkbox check-column" name="delete_tag[]" value="<?php echo $category->category_id; ?>" /></td>
                <td><?php echo $category->category_name ?>
                  <div class="hidden" style="display:none" id="inline_<?php echo $category->category_id; ?>">
                    <div class="parent">0</div>
                  </div>
                </td>
                <td>
                  <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'blog', 'controller' => 'settings', 'action' => 'edit-category', 'id' => $category->category_id), $this->translate('Edit'), array('class' => 'smoothbox')) ?> | <?php echo $this->htmlLink('javascript:void(0);', $this->translate('Delete'), array('class' => 'deleteCat','data-url'=>$category->category_id)); ?>
                </td>
              </tr>
              <?php //Subcategory Work
                $subcategory = Engine_Api::_()->getDbtable('categories', 'blog')->getSubcategory(array('column_name' => "*", 'category_id' => $category->category_id));
                foreach ($subcategory as $subCategory):  ?>
                  <tr id="categoryid-<?php echo $subCategory->category_id; ?>" data-id="<?php echo $subCategory->category_id; ?>">
                    <td><input type="checkbox"  class="checkbox check-column" name="delete_tag[]" value="<?php echo $subCategory->category_id; ?>" /></td>
                    <td>-&nbsp;<?php echo $subCategory->category_name ?>
                      <div class="hidden" style="display:none" id="inline_<?php echo $subCategory->category_id; ?>">
                        <div class="parent"><?php echo $subCategory->subcat_id; ?></div>
                      </div>
                    </td>
                    <td>
                      <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'blog', 'controller' => 'settings', 'action' => 'edit-category', 'id' => $subCategory->category_id), $this->translate('Edit'), array('class' => 'smoothbox')) ?> | <?php echo $this->htmlLink('javascript:void(0);', $this->translate('Delete'), array('class' => 'deleteCat','data-url'=>$subCategory->category_id)) ?>
                    </td>
                  </tr>
                  <?php //SubSubcategory Work
                  $subsubcategory = Engine_Api::_()->getDbtable('categories', 'blog')->getSubsubcategory(array('column_name' => "*", 'category_id' => $subCategory->category_id));
                  foreach ($subsubcategory as $subsubCategory): ?>
                    <tr id="categoryid-<?php echo $subsubCategory->category_id; ?>" data-id="<?php echo $subsubCategory->category_id; ?>">
                      <td><input type="checkbox" class="checkbox check-column" name="delete_tag[]" value="<?php echo $subsubCategory->category_id; ?>" /></td>
                      <td>--&nbsp;<?php echo $subsubCategory->category_name ?>
                        <div class="hidden" style="display:none" id="inline_<?php echo $subCategory->category_id; ?>">
                          <div class="parent"><?php echo $subsubCategory->subsubcat_id; ?></div>
                        </div>
                      </td>
                      <td>
                        <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'blog', 'controller' => 'settings', 'action' => 'edit-category', 'id' => $subsubCategory->category_id), $this->translate('Edit'), array('class' => 'smoothbox')) ?> | <?php echo $this->htmlLink('javascript:void(0);', $this->translate('Delete'), array('class' => 'deleteCat','data-url'=>$subsubCategory->category_id)) ?>
                      </td>
                    </tr>
                  <?php endforeach; ?>
                <?php endforeach; ?>
              <?php endforeach; ?>
            </tbody>
          </table>
          <span class='buttons'>
            <button type="button" id="deletecategoryselected" class="upload_image_button button"><?php echo $this->translate("Delete Selected") ?></button>
          </span>
        </form>
      </div>
    </div>
  </div>
</div>
<script type="application/javascript">

ajaxurl = en4.core.baseUrl+"admin/blog/settings/change-order";
scriptJquery('#parent').click(function() {
 if(scriptJquery('#parent').val() > 0)
   scriptJquery('#show_level').hide();
 else
   scriptJquery('#show_level').show();
});

scriptJquery (document).ready(function (e) {
  scriptJquery ('#addcategory').on('submit',(function(e) {
    var error = false;
    var nameFieldRequired = scriptJquery('#tag-name').val();
    if(!nameFieldRequired){
        scriptJquery('#name-required').css('background-color','#ffebe8');
        scriptJquery('#tag-name').css('border','1px solid red');
        error = true;
    }else{
      scriptJquery('#name-required').css('background-color','');
      scriptJquery('#tag-name').css('border','');
    }

    if(error){
      scriptJquery('html, body').animate({
          scrollTop: scriptJquery('#addcategory').position().top },
          1000
          );
      return false;
    }
    scriptJquery('#add-category-overlay').css('display','block');
    e.preventDefault();
    var form = scriptJquery('#addcategory');
    var formData = new FormData(this);
    formData.append('is_ajax', 1);
    scriptJquery .ajax({
      type:'POST',
      url: scriptJquery(this).attr('action'),
      data:formData,
      cache:false,
      contentType: false,
      processData: false,
      success:function(data){
          scriptJquery('#add-category-overlay').css('display','none');
          data = scriptJquery.parseJSON(data); 

          parent = scriptJquery('#parent').val();
          if ( parent > 0 && scriptJquery('#categoryid-' + parent ).length > 0 ){ // If the parent exists on this page, insert it below. Else insert it at the top of the list.
          var scrollUpTo= '#categoryid-' + parent;
            scriptJquery( '.admin_table #categoryid-' + parent ).after( data.tableData ); // As the parent exists, Insert the version with - - - prefixed
          }else{
            var scrollUpTo = '#multimodify_form';
            scriptJquery( '.admin_table' ).prepend( data.tableData ); // As the parent is not visible, Insert the version with Parent - Child - ThisTerm					
          }
          if ( scriptJquery('#parent') ) {
            // Create an indent for the Parent field
            indent = data.seprator;
            if(indent != 3)
              form.find( 'select#parent option:selected' ).after( '<option value="' + data.id + '">' + indent + data.name + '</option>' );
          }
          scriptJquery('html, body').animate({
            scrollTop: scriptJquery(scrollUpTo).position().top },
            1000
            );
          scriptJquery('#addcategory')[0].reset();
      },
      error: function(data){
        //silence
      }
    });
  }));
  scriptJquery("#submitaddcategory").on("click", function() {
      scriptJquery("#addcategory").submit();
  });
});

function selectAll() {
  var i;
  var multimodify_form = document.getElementById('multimodify_form');
  var inputs = multimodify_form.elements;
  for (i = 1; i < inputs.length - 1; i++) {
    if (!inputs[i].disabled) {
      inputs[i].checked = inputs[0].checked;
    }
  }
}

scriptJquery("#deletecategoryselected").click(function(){
  var n = scriptJquery(".checkbox:checked").length;
  if(n>0){
	  var confirmDelete = confirm('<?php echo $this->string()->escapeJavascript($this->translate("Are you sure you want to delete the selected categories?")) ?>');
		if(confirmDelete){
      var selectedCategory = new Array();
      if (n > 0){
        scriptJquery(".checkbox:checked").each(function(){
            scriptJquery('#categoryid-'+scriptJquery(this).val()).css('background-color','#ffebe8');
            selectedCategory.push(scriptJquery(this).val());
        });
        var scrollToError = false;
        scriptJquery.post(window.location.href,{data:selectedCategory,selectDeleted:'true'},function(response){
          response = scriptJquery.parseJSON(response); 
          var ids = response.ids;
          if(response.diff_ids.length>0){
              scriptJquery('#error-message-category-delete').html("Red mark category can't delete.You need to delete lower category of that category first.<br></br>");
              scriptJquery('#error-message-category-delete').css('color','red');
                scrollToError = true;
          }else{
            scriptJquery('#error-message-category-delete').html("");
              scriptJquery('#error-message-category-delete').css('color','');
          }
          scriptJquery('#multimodify_form')[0].reset();
          if(response.ids){
            //error-message-category-delete;
            for(var i =0;i<=ids.length;i++){
              scriptJquery('select#parent option[value="' + ids[i] + '"]').remove();
              scriptJquery('#categoryid-'+ids[i]).fadeOut("normal", function() {
                  scriptJquery(this).remove();
              });
            }
          }
          if(scrollToError){
            scriptJquery('html, body').animate({
                    scrollTop: scriptJquery('#addcategory').position().top },
                    1000
            );
          }
        });
        return false;
      }
		}
  }
});

scriptJquery(document).on('click','.deleteCat',function(){
	var id = scriptJquery(this).attr('data-url');
	var confirmDelete = confirm('<?php echo $this->string()->escapeJavascript($this->translate("Are you sure you want to delete the selected category?")) ?>');
	if(confirmDelete){
    scriptJquery('#categoryid-'+id).css('background-color','#ffebe8');
    var selectedCategory=[id];
    var scrollToError = false;
    scriptJquery.post(window.location.href,{data:selectedCategory,selectDeleted:'true'},function(response){
    response = scriptJquery.parseJSON(response); 
      if(response.ids){
        var ids = response.ids;
        if(response.diff_ids.length>0){
          scriptJquery('#error-message-category-delete').html("Red mark category can't delete.You need to delete lower category of that category first.<br></br>");
          scriptJquery('#error-message-category-delete').css('color','red');
        }else{
          scriptJquery('#error-message-category-delete').html("");
            scriptJquery('#error-message-category-delete').css('color','');
        }
        for(var i =0;i<=ids.length;i++){
          scriptJquery('select#parent option[value="' + ids[i] + '"]').remove();
          scriptJquery('#categoryid-'+ids[i]).fadeOut("normal", function() {
              scriptJquery(this).remove();
          });
        }
        if(scrollToError){
          scriptJquery('html, body').animate({
            scrollTop: scriptJquery('#addcategory').position().top },
            1000
          );
        }
      }
		});
	}
});
</script>
