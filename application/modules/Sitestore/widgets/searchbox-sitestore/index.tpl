<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Controller.php 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 
include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/common_style_css.tpl';
?>
<ul class="seaocore_sidebar_list">
	<li>
		<?php echo $this->form->setAttrib('class', 'sitestore-search-box')->render($this) ?>
	</li>
</ul>	

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  en4.core.runonce.add(function()
  {
    var item_count = 0;
    var contentAutocomplete =scriptJquery('#titleAjax').selectize({

        maxItems: 1,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
            render: {
            option: function(token, escape) {
                if (typeof token.label != 'undefined') {

                    var content = '';
                    var seeMoreText = '<?php echo $this->string()->escapeJavascript($this->translate('See more results for') . ' '); ?>';
                     //  if (token.type == 'no_resuld_found') {
                     //   content = `<li class="option-listing" id="sitecoretheme_search_${token.type}"> <div class="option-choices">${token.label} </div></li>`;
                     // }

                    if (token.store_url != 'seeMoreLink') {

                            content = content + `
                       <li class="" store_url= "${token.store_url}" onMouseDown="javascript:getStoreResults('${token.store_url}')">
                       ${token.photo}
                       <div>
                       ${token.label}
                       </div>
                       <input type="hidden" value="${token}"/>
                       </li>
                        `;
                    }
                    if (token.store_url == 'seeMoreLink') {
 
                          var titleAjax1 = scriptJquery('#titleAjax').val();
                          content = content +`<li id='stopevent'>
                          <div class="options-choices" onclick="javascript:Seemore()">${seeMoreText + '"' + titleAjax1 + '"'}</div></li>`;
            
                    }
                    return content;
                }
            }
       },
      markQueryValueCustom: function (str) {
            return (!this.options.markQuery || !this.queryValue) ? str
                    : str.replace(new RegExp('(' + ((this.options.filterSubset) ? '' : '^') + this.queryValue.escapeRegExp() + ')', (this.options.filterCase) ? '' : 'i'), '<b>$1</b>');
        },
        onShow: function () {
            scriptJquery('#'+'<?php echo $loadingImageId; ?>').attr('style','display:none');
        },
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('action' => 'get-search-stores'), "sitestore_general", true) ?>',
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


        contentAutocomplete.on('onSelection', function(element, selected, value, input) {
            window.addEventListener('keyup', function(e) {
                if (e.key == 'enter') {
                    if (selected.retrieve('autocompleteChoice') != 'null') {
                        var url = selected.retrieve('autocompleteChoice').store_url;
                        if (url == 'seeMoreLink') {
                            Seemore();
                        }
                        else {
                            window.location.href = url;
                        }
                    }
                }
            });
        });
      });
  function Seemore() {
    scriptJquery('#stopevent').off('click');
    var url = '<?php echo $this->url(array('action' => 'index'), 'sitestore_general', true); ?>';
  	window.location.href= url + "?search=" + encodeURIComponent(scriptJquery('#title').val());
  }

  function getStoreResults(url) {
    if(url != 'null' ) {
      if (url == 'seeMoreLink') {
        Seemore();
      }
      else {
        window.location.href=url;
      }
    }
  }
</script>
