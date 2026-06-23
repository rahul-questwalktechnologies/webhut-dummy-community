<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitefaq
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2012-18-05 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php 
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
  	              . 'application/modules/Sitefaq/externals/styles/style_sitefaq.css');
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<!-- <script type="text/javascript">
  en4.core.runonce.add(function() {

    if(document.getElementById('text')) {
      var contentAutocomplete = scriptJquery('#text').selectize({
        maxItems: 1,
        valueField: 'id',
        labelField: 'label',
        searchField: 'label',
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
            url: '<?php echo $this->url(array('module' => 'sitefaq', 'controller' => 'index', 'action' => 'get-item', 'privacy' => $this->privacy), 'default', true) ?>',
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
      let title = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue()).text();
      // document.getElementById('resource_id').value = this.value;
      document.getElementById('title').value = title;
    });
  
  });
</script> -->

<script type="text/javascript">
  en4.core.runonce.add(function()
  { 
    
    if(document.getElementById('text')) {
      var contentAutocomplete = scriptJquery('#text').selectize({
        maxItems: 1,
        valueField: 'id',
        labelField: 'label',
        searchField: 'label',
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
            url: '<?php echo $this->url(array('module' => 'sitefaq', 'controller' => 'index', 'action' => 'get-item', 'privacy' => $this->privacy), 'default', true) ?>',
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
      let title = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue()).text();
      document.getElementById('text').value = title;
      scriptJquery('#filter_form_search_box').submit();
    });

		if(document.getElementById('text')){
			new OverText(document.getElementById('text'), {
				poll: true,
				pollInterval: 500,
				positionOptions: {
					position: ( en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
					edge: ( en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
					offset: {
						x: ( en4.orientation == 'rtl' ? -4 : 4 ),
						y: 2
					}
				}
			});
		}

  });
</script>

<div class="sitefaq_search">
	<form id='filter_form_search_box' method='get' action='<?php echo $this->url(array('action' => 'browse'), 'sitefaq_general', true) ?>'>
		<?php if($this->heading): ?>
			<div class="sitefaq_search_head">
				<?php echo $this->translate("Hi %s, what do you need help with?", $this->display_name);?>
			</div>
		<?php endif; ?>
		<div class="sitefaq_search_element_wrapper">
			<input id="text" class="text" maxlength='100' name="search" type='text' placeholder="<?php echo $this->translate($this->blur_text);?>" />
		</div>
		<input class="search_button" type="submit" value="submit"  />
	</form>
</div>