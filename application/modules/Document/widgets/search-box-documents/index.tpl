<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Controller.php 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<ul class="seaocore_sidebar_list">
    <li>
        <?php echo $this->form->setAttrib('class', 'document-search-box')->render($this) ?>
    </li>
</ul>

<script type="text/javascript">
  en4.core.runonce.add(function() {

    if(document.getElementById('title')) {
      var contentAutocomplete = scriptJquery('#title').selectize({
        maxItems: 1,
        valueField: 'id',
        labelField: 'label',
        searchField: 'label',
        render: {
          option: function(item, escape) {
            console.log(item.id);
            if (item.id == 'stopevent') {
              return `<div id='stopevent' class="autocompleter-choicess" document_url=${item.document_url} onclick="javascript:Seemore()">See More Results for ${item.label}</div>`;
            }
            if (typeof item.label != undefined) {
              return `<div id=${item.id} document_url=${item.document_url} class="autocompleter-choices1">
                <span class="autocompleter-choice1">${item.photo}</span>
                <span class="autocompleter-choice1">${item.label}</span>
              </div>`;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('action' => 'get-search-documents'), 'document_home', true) ?>',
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
      let selected_element = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue())[0];
      let title = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue()).text();
      document.getElementById('title').value = title;
      if (selected_element) {
        let ele = document.getElementById(selected_element.getAttribute('data-value'));
        if(selected_element && ele) {
          var url = ele.getAttribute('document_url');
          if (url == 'seeMoreLink') {
            Seemore();
          }
          else {
            window.location.href=url;
          }
        }
      }
    });
  
  });


    function Seemore() {
        scriptJquery('#stopevent').off('click');
        var url = '<?php echo $this->url(array('action' => 'browse'), 'document_browse', true); ?>';
        window.location.href = url + "?search=" + encodeURIComponent(document.getElementById('title').value);
    }

    function getDocumentResults(url) {
        if (url != 'null') {
            if (url == 'seeMoreLink') {
                Seemore();
            } else {
                window.location.href = url;
            }
        }
    }
</script>