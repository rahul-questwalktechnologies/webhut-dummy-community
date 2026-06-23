<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/core.js');
?>
<?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/styles.css'); ?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
    var pageAction = function (page) {
        scriptJquery('#page').val(page);
        scriptJquery('#filter_form').submit();
    };

    var searchSitevideos = function () {

        var formElements = scriptJquery('#filter_form').find('li');
        formElements.each(function (i, el) {
            var field_style = el.style.display;
            if (field_style == 'none') {
                el.remove();
            }
        });

        if (en4.seaocore.browser.msieversion()) {
            document.getElementById('filter_form').submit();
        } else {
            scriptJquery('#filter_form').submit();
        }
    };

    en4.core.runonce.add(function () {
        scriptJquery('#filter_form input[type=text]').each(function (i, f) {
            if (f.value == '' && f.id.match(/\min$/)) {
                new OverText(f, {'textOverride': 'min', 'element': 'span'});
                //f.attr('class', 'integer_field_unselected');
            }
            if (f.value == '' && f.id.match(/\max$/)) {
                new OverText(f, {'textOverride': 'max', 'element': 'span'});
                //f.attr('class', 'integer_field_unselected');
            }
        });
    });
</script>

<?php if ($this->viewType == 'horizontal'): ?>
    <div class="seaocore_searchform_criteria <?php
    if ($this->whatWhereWithinmile): echo "seaocore_searchform_criteria_advanced";
    endif;
    if ($this->viewType == 'horizontal'): echo " seaocore_search_horizontal";
    endif;
    ?>">
             <?php echo $this->form->render($this); ?>
    </div>
<?php else: ?>
    <div class="seaocore_searchform_criteria">
        <?php echo $this->form->render($this); ?>
    </div>
<?php endif; ?>

<script type="text/javascript">
    en4.core.runonce.add(function()
    {
        if(document.getElementById('video_title')) {
            var contentAutocomplete = scriptJquery('#video_title').selectize({
                maxItems: 1,
                valueField: 'id',
                labelField: 'label',
                searchField: 'label',
                render: {
                  option: function(item, escape) {
                    if (item.id == 'stopevent') {
                      return `<div id=${item.id} class="autocompleter-choicess" sitevideo_url=${item.sitevideo_url} onclick="javascript:Seemore()">See More Results for ${item.label}</div>`;
                    }
                    if (typeof item.label != undefined) {
                      return `<div id=${item.id} sitevideo_url=${item.sitevideo_url} onclick="javascript:getPageResults('${item.sitevideo_url}')" class="autocompleter-choices1">
                        <span class="autocompleter-choice1">${item.label}</span>
                      </div>`;
                    }
                  }
                },
                load: function(query, callback) {
                  if (!query.length) return callback();
                  scriptJquery.ajax({
                    url: '<?php echo $this->url(array('action' => 'get-search-videos'), "sitevideo_video_general", true) ?>',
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

            scriptJquery(contentAutocomplete).on('change', function(e) { 
              let selected_element = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue())[0];
              let title = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue()).text();
              document.getElementById('video_title').value = title;
                if (selected_element) {
                    let ele = document.getElementById(selected_element.getAttribute('data-value'));
                    if(selected_element && ele) {
                        var url = ele.getAttribute('sitevideo_url');
                        if (url == 'seeMoreLink') {
                            Seemore();
                        }
                        else {
                            window.location.href=url;
                        }
                    }
                }
            });
        }
    });

    function Seemore() {
        scriptJquery('#stopevent').off('click');
        var url = '<?php echo $this->url(array('action' => 'browse'), "sitevideo_video_general", true); ?>';
        window.location.href = url + "?search=" + encodeURIComponent(scriptJquery('#video_title').val());
    }

    function getPageResults(url) {
        if (url != 'null') {
            if (url == 'seeMoreLink') {
                Seemore();
            }
            else {
                window.location.href = url;
            }
        }
    }
</script>