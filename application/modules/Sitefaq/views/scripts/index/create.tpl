<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitefaq
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 6590 2012-18-05 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');

  $this->headScript()
		->appendFile($this->layout()->staticBaseUrl.'application/modules/Sitefaq/externals/scripts/categories.js');
?>

<script type="text/javascript">
  en4.core.runonce.add(function() {

    if(document.getElementById('tags')) {
      var contentAutocomplete = scriptJquery('#tags').selectize({
        maxItems: 10,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
        render: {
          option: function(item, escape) {
            if (typeof item.label != 'undefined') {
              return `<div id=${item.id} class="autocompleter-choices1">
                <span class="autocompleter-choice1">${item.label}</span>
              </div>`;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('module' => 'seaocore', 'controller' => 'index', 'action' => 'tag-suggest', 'resourceType' => 'sitefaq_faq'), 'default', true) ?>',
            data: { text: query },
            success: function (token) {
              callback(token);
            },
            error: function () {
              callback([]);
            }
          });
        }
      });
    }
  
    scriptJquery(contentAutocomplete).on('change', function(e) {
      document.getElementById('tags').value = this.value;
    });
  
  });

  var sub = '';
	var cat = '<?php echo $this->category_id ?>';
	if(cat != '') {
		sub = '<?php echo $this->subcategory_id; ?>';
		subcategories(cat, sub, field_id);
	}
	var sitefaq_subcategory_url = '<?php echo $this->url(array('action' => 'sub-category'), 'sitefaq_category', true);?>';
	var sitefaq_subsubcategory_url = '<?php echo $this->url(array('action' => 'subsub-category'), 'sitefaq_category', true);?>';
</script>

<?php 
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
  	              . 'application/modules/Sitefaq/externals/styles/style_sitefaq.css');
?>

<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl.'application/modules/Sitefaq/externals/scripts/categories.js'); ?>

<?php if( engine_count($this->navigation) ): ?>
	<div class="headline">
		<h2>
	  	<?php echo $this->translate('FAQs'); ?>
		</h2>
  	<div class='tabs'>
    	<?php echo $this->navigation()->setContainer($this->navigation)->menu()->render() ?>
  	</div>
	</div>  
<?php endif; ?>

<div class='global_form sitefaq_form'>
  <?php echo $this->form->render($this) ?>

	<div id="addCategoryLink" class="form-wrapper">
		<div class="form-label">&nbsp;</div>
		<div class="form-element">
			<a href="javascript: void(0);" onclick="return addAnotherOption();"><b><?php echo $this->translate("Add another category") ?></b></a>
		</div>
	</div>

	<?php if($this->languageCount > 1 && $this->multiLanguage): ?>
		<div id="multiLanguageLinkShow" class="form-wrapper">
			<div class="form-label">&nbsp;</div>
			<div class="form-element">
				<a href="javascript: void(0);" onclick="return multiLanguageOption(2);"><b><?php echo $this->translate("Create FAQ in the multiple languages supported by this website.") ?></b></a>
			</div>
		</div>

		<div id="multiLanguageLinkHide" class="form-wrapper">
			<div class="form-label">&nbsp;</div>
			<div class="form-element">
				<a href="javascript: void(0);" onclick="return multiLanguageOption(1);"><b><?php echo $this->translate("Create FAQ in the primary language of this website.") ?></b></a>
			</div>
		</div>
	<?php endif; ?>

  <script type="text/javascript">
		var maxCategories = '<?php echo $this->maxCategories; ?>';
		var category_exist = '<?php echo $this->category_exist; ?>';
		var multiLanguage = '<?php echo $this->multiLanguage;?>';
		var languageCount = '<?php echo $this->languageCount; ?>';
		var count = <?php echo $this->alreadyCreated; ?>;

		if( maxCategories <= 1 || count >= maxCategories) {
			document.getElementById('addCategoryLink').remove();
		}
		else {
			var addCategoryLinkElement = document.getElementById('addCategoryLink');
		}
		
		var bodyParent = scriptJquery('#'+'<?php echo $this->add_show_hide_link; ?>').parent().parent();
    var optionParent = scriptJquery('#'+'category_id_'+count).parent().parent().parent();
		var categoryElement = document.getElementById('category_id_1');
		
		var addAnotherOption = window.addAnotherOption = function () {

			if (maxCategories && count >= maxCategories) {
				return !alert(new String('<?php echo $this->string()->escapeJavascript($this->translate("Maximum of %s categories are permitted.")) ?>').replace(/%s/, maxCategories));
				return false;
			}

			count = count + 1;

			// START CATEGORY CODE
			var select = document.createElement("select");

			//ADD OPTION ELEMENTS
			for(i=0; i< categoryElement.options.length; i++) {
				//CREATE A OPTION ELEMENT DYNAMICALLY
				var option = document.createElement("option");
				option.text = categoryElement.options[i].text;
				option.value = categoryElement.options[i].value;
				select.add(option, null);
			}

			select.id = 'category_id_'+count;
			select.name = 'category_id_'+count;
			select.onchange = function() { 
				subcategories(this.value, '', this.id);
			};

			var wrapperDiv = scriptJquery.crtEle("div");
			wrapperDiv.attr('id', 'category_id_'+count+'-wrapper');
			wrapperDiv.attr("class", "form-wrapper");

			var labelDiv = scriptJquery.crtEle("div");
			labelDiv.attr('id', 'category_id_'+count+'-label');
			labelDiv.attr("class", "form-label");

			var labelChieldDiv = scriptJquery.crtEle("label");
			labelChieldDiv.attr("class", "required");

			var elementDiv = scriptJquery.crtEle("div");
			elementDiv.attr('id', 'category_id_'+count+'-element');
			elementDiv.attr("class", "form-element");

			var fleftDiv = scriptJquery.crtEle("div");
			fleftDiv.attr("class", "fleft");

			scriptJquery(select).appendTo(fleftDiv);
			(fleftDiv).appendTo(elementDiv);
			(labelDiv).appendTo(wrapperDiv);
			(labelChieldDiv).appendTo(labelDiv);
			(elementDiv).appendTo(wrapperDiv);
			(wrapperDiv).appendTo(scriptJquery('#category_id_'+(count-1)+'-wrapper'));

			// END CATEGORY CODE

			// START SUBCATEGORY CODE
			var selectSubCategory = document.createElement("select");

			selectSubCategory.id = 'subcategory_id_'+count;
			selectSubCategory.name = 'subcategory_id_'+count;
			selectSubCategory.onchange = function() { 
				changesubcategory(this.value, this.id);
			};

			var wrapperImageDivSub = scriptJquery.crtEle("div");
			wrapperImageDivSub.attr('id', 'subcategory_id_'+count+'_backgroundimage');

			var wrapperDivSub = scriptJquery.crtEle("div");
			wrapperDivSub.attr('id', 'subcategory_id_'+count+'-wrapper');
			wrapperDivSub.attr("style", "display:none;");

			var elementDivSub = scriptJquery.crtEle("div");
			elementDivSub.attr('id', 'subcategory_id_'+count+'-element');

			var fleftDivSub = scriptJquery.crtEle("div");
			fleftDivSub.attr("class", "fleft");

			scriptJquery(selectSubCategory).appendTo(elementDivSub);
			(elementDivSub).appendTo(wrapperDivSub);
			(wrapperDivSub).appendTo(fleftDivSub);
			(fleftDivSub).appendTo(addCategoryLinkElement);
			wrapperDivSub.after(wrapperImageDivSub);
			// END SUBCATEGORY CODE

			// START CREATE 3RD LEVEL CATEGORY ELEMENT
			var selectSubSubCategory = document.createElement("select");

			selectSubSubCategory.id = 'subsubcategory_id_'+count;
			selectSubSubCategory.name = 'subsubcategory_id_'+count;

			var wrapperImageDivSubSub = scriptJquery.crtEle("div");
			wrapperImageDivSubSub.attr('id', 'subsubcategory_id_'+count+'_backgroundimage');

			var wrapperDivSubSub = scriptJquery.crtEle("div");
			wrapperDivSubSub.attr('id', 'subsubcategory_id_'+count+'-wrapper');
			wrapperDivSubSub.attr("style", "display:none;");

			var elementDivSubSub = scriptJquery.crtEle("div");
			elementDivSubSub.attr('id', 'subsubcategory_id_'+count+'-element');

			var fleftDivSubSub = scriptJquery.crtEle("div");
			fleftDivSubSub.attr("class", "fleft");

			scriptJquery(selectSubSubCategory).appendTo(elementDivSubSub);
			(elementDivSubSub).appendTo(wrapperDivSubSub);
			(wrapperDivSubSub).appendTo(fleftDivSubSub);
			(fleftDivSubSub).appendTo(addCategoryLinkElement);
			(wrapperImageDivSubSub).appendTo(wrapperDivSubSub);
			// END CREATE 3RD LEVEL CATEGORY ELEMENT

			scriptJquery(fleftDiv).after(fleftDivSub);
			scriptJquery(fleftDivSub).after(fleftDivSubSub);

			if( maxCategories && count >= maxCategories ) {
				document.getElementById('addCategoryLink').remove();
			}
		}

		window.addEventListener('DOMContentLoaded', function() {

			if( maxCategories > 1 && count < maxCategories) {
				optionParent.after(document.getElementById('addCategoryLink'));
			}

			if(multiLanguage == 1 && languageCount > 1) {
				bodyParent.after(document.getElementById('multiLanguageLinkShow'));
				bodyParent.after(document.getElementById('multiLanguageLinkHide'));
				multiLanguageOption(1);
			}

			if( maxCategories == 1 || category_exist != 1) {
				document.getElementById('addCategoryLink').remove();
			}
		});

		var multiLanguageOption = function (show) {
			<?php foreach($this->languageData as $value): if($this->defaultLanguage == $value) { continue; } if($value == 'en') { $value = ''; } else { $value = "_$value";}?>
				if(show == 1) { 
					scriptJquery('#title'+'<?php echo $value; ?>'+'-wrapper').css('display', 'none');
					scriptJquery('#body'+'<?php echo $value; ?>'+'-wrapper').css('display', 'none');
					scriptJquery('#multiLanguageLinkShow').css('display', 'block');
					scriptJquery('#multiLanguageLinkHide').css('display', 'none');
				}
				else {
					scriptJquery('#title'+'<?php echo $value; ?>'+'-wrapper').css('display', 'block');
					scriptJquery('#body'+'<?php echo $value; ?>'+'-wrapper').css('display', 'block');
					scriptJquery('#multiLanguageLinkShow').css('display', 'none');
					scriptJquery('#multiLanguageLinkHide').css('display', 'block');
				}
			<?php endforeach;?>
		}
  </script>
</div>