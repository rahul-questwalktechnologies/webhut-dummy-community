<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepwa
 * @copyright  Copyright 2018-2019 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2018-11-20 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<?php $content = $this->identity; ?>
<?php $containerId = $content . '_titleAjax'; ?>
<?php $loadingImageId = 'main-search-loading_' . $content; ?>
<?php $defaultContentId = $content . '_default_content'; ?>
<?php $showDefaultContentId = $content . '_show_default_content'; ?>
<?php $hideContentId = $content . '_hide_content'; ?>
<?php $functionName = 'showDefaultContent' . $content; ?>
<?php $hidefunctionName = 'hideContent' . $content; ?>
<?php $buttonId = 'search_button_' . $content; ?>
<?php $pageResultFunctionName = 'getPageResults' . $content; ?>
<?php $seeMoreFunctionName = 'seeMoreSearch' . $content; ?>

<div class="<?php if( $this->searchbox_width == 0 ): ?>sitepwa_search_box_wrap <?php else: ?>layout_sitepwa_search_wrapper<?php endif; ?> ">
  <div id='global_search_form_container'>
    <form id="global_search_form" action="<?php echo $this->url(array('controller' => 'search'), 'default', true) ?>" method="get"> 
      <?php echo $div; ?>
      <input type='text' class='text suggested' onclick="<?php echo $functionName; ?>('click');"  name='query' id='<?php echo $containerId; ?>' size='20' maxlength='130' placeholder="<?php echo $this->translate('Search'); ?>"  autocomplete="off"/>
<!--          <button><i class="fa fa-search"></i></button>-->
      <span style="display: none;" class="fright" id="<?php echo $loadingImageId; ?>">
        <img alt="Loading" src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepwa/externals/images/loading.gif" align="middle" />
      </span>
    </form> 
  </div>
</div>

<script type='text/javascript'>
  function <?php echo $hidefunctionName; ?>() {
    if (document.getElementById('<?php echo $hideContentId; ?>'))
      document.getElementById('<?php echo $hideContentId; ?>').style.opacity = '0';
    if (document.getElementById('<?php echo $showDefaultContentId; ?>'))
      document.getElementById('<?php echo $showDefaultContentId; ?>').style.display = 'none';
    document.getElementById('<?php echo $loadingImageId; ?>').style.display = 'none';
  }

  function sitepwa_search_hide(classname) {

    var node = document.getElementsByTagName("body")[0];
    var a = [];
    var re = new RegExp('\\b' + classname + '\\b');
    var els = node.getElementsByTagName("*");
    for (var i = 0, j = els.length; i < j; i++)
      if (re.test(els[i].className))
        a.push(els[i]);
    return a;
  }

  function <?php echo $functionName; ?>(event, key) {

    if (scriptJquery('.sitepwa-search-stoprequest').hasClass('sitepwa-search-remove')) {
      scriptJquery('.sitepwa-search-stoprequest').removeClass('sitepwa-search-remove')
    }

    if (event == 'enter' && scriptJquery('<?php echo $containerId; ?>').val() == '') {
      scriptJquery('<?php echo $showDefaultContentId; ?>').css('display','none');
      scriptJquery('<?php echo $loadingImageId; ?>').css('display','none');
      var elements = new Array();
      var z = 1;
      elements = sitepwa_search_hide('sitepwa-search-stoprequest');
      for (i in elements) {
        if (z == 1 && elements.length > 1)
          elements[i].addClass('sitepwa-search-remove');
        z++;
      }
      if (scriptJquery('<?php echo $defaultContentId; ?>')) {
        var explodedValue = $('<?php echo $defaultContentId; ?>').value.split(',label:');
        scriptJquery('<?php echo $containerId; ?>').val(explodedValue[1]);
<?php echo $pageResultFunctionName; ?>(explodedValue[0], explodedValue[1])
        return;
      }
    } else if (event == 'enter' && $('<?php echo $containerId; ?>').value != '') {
<?php echo $pageResultFunctionName; ?>('seeMoreLink', '');
    }
    if (scriptJquery('<?php echo $containerId; ?>').val() == '') {
      if (scriptJquery('<?php echo $hideContentId; ?>'))
        scriptJquery('<?php echo $hideContentId; ?>').css('opacity','1');
      if (scriptJquery('<?php echo $showDefaultContentId; ?>'))
        scriptJquery('<?php echo $showDefaultContentId; ?>').css('display','block');
      scriptJquery('<?php echo $loadingImageId; ?>').css('display','none');
      var elements = new Array();
      var z = 1;
      elements = sitepwa_search_hide('sitepwa-search-stoprequest');
      for (i in elements) {
        if (z == 1 && elements.length > 1)
          elements[i].addClass('sitepwa-search-remove');
        z++;
      }
      return;
    } else {
      if (event == 'keyup' && key != 'down' && key != 'up') {
        scriptJquery('<?php echo $loadingImageId; ?>').css('display','inline-block');
      }
      if ($('<?php echo $showDefaultContentId; ?>'))
        scriptJquery('<?php echo $showDefaultContentId; ?>').css('display','none');
    }
  }

  scriptJquery('<?php echo $containerId; ?>').on('keyup', function (e) {

    if (scriptJquery('advmenu_mini_menu_titleAjax')) {
      var OriginalString = scriptJquery('#advmenu_mini_menu_titleAjax').val();
      scriptJquery('advmenu_mini_menu_titleAjax').val(OriginalString.replace(/(<([^>]+)>)/ig, ""));
    }

    if (e.key == 'enter')
<?php echo $functionName; ?>('enter');
    else
<?php echo $functionName; ?>('keyup', e.key);
  });

  en4.core.runonce.add(function ()
  {
    scriptJquery(document.body).on('click', function (event) {
      var str = event.target.className;
      if (str.trim() == "text suggested") {
        return;
      }
      var elements = new Array();
      var z = 1;
      elements = sitepwa_search_hide('sitepwa-search-stoprequest');
      for (i in elements) {
        if (z == 1 && elements.length > 1)
          elements[i].addClass('sitepwa-search-remove');
        z++;
      }
      if (event.target.id != '<?php echo $buttonId ?>' && event.target.id != '<?php echo $containerId ?>') {
<?php echo $hidefunctionName; ?>();
      }
    });

    var contentLimit = '<?php echo $this->totalLimit ?>';
    var requestURL = '<?php echo $this->url(array('module' => 'sitepwa', 'controller' => 'index', 'action' => 'get-search-content', 'limit' => $this->limit), "default", true) ?>';


    scriptJquery('#<?php echo $containerId; ?>').selectize({
      maxItems: contentLimit,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: requestURL,
          data: { 
            text: query,               
          },
          success: function (transformed) {
            callback(transformed);
          },
          error: function () {
            callback([]);
          }
        });
      },
      render: {
        option: function(token, escape) {
          if (token.type == 'no_resuld_found') {
            var choice = scriptJquery.crtEle('div', {'class': 'autocompleter-choices', 'id': 'sitepwa_search_' + token.type});
            scriptJquery.crtEle('div', {'class': 'autocompleter-choicess'}).html(token.label).injectSeaoCustom(choice);

            choice.data('autocompleteChoice', token);

            return choice;
          }

          if (typeof token.label != 'undefined') {
            var seeMoreText = '<?php echo $this->string()->escapeJavascript($this->translate('See more results for') . ' '); ?>';

            if (token.item_url != 'seeMoreLink') {
              var choice = scriptJquery.crtEle('div', {'class': 'autocompleter-choices', 'item_url': token.item_url, onclick: 'javascript:<?php echo $pageResultFunctionName; ?>("' + token.item_url + '")'}).html(token.photo);

              var divEl = scriptJquery.crtEle('div', {
                'class': 'autocompleter-choice'
              }).html(token.type ? '<span class="autocompleter-queried">' + token.label + '</span>' : token.label);

              scriptJquery.crtEle('div', {
                'class': 'seaocore_txt_light f_small'
              }).html(token.type).injectSeaoCustom(divEl);

              divEl.injectSeaoCustom(choice);

              scriptJquery.crtEle('input', {
                'type': 'hidden',
              }).val(JSON.stringify(token)).injectSeaoCustom(choice);

              choice.data('autocompleteChoice', token);

              return choice;
            }
            if (token.item_url == 'seeMoreLink') {
              var titleAjax1 = encodeURIComponent(scriptJquery('#<?php echo $containerId; ?>').val());
              
              var choice = scriptJquery.crtEle('div', {'class': 'autocompleter-choices', 'id': 'sitepwa_search_choice_stop_event', 'item_url': ''}).html('');

              scriptJquery.crtEle('div', {'class': 'autocompleter-choicess', onclick: 'javascript:<?php echo $seeMoreFunctionName ?>()'}).html(seeMoreText + '"' + titleAjax1 + '"').injectSeaoCustom(choice);

              choice.data('autocompleteChoice', token);

              return choice;
            }
          }
        }
      },
      onItemAdd: function(value, $item) {
        if (scriptJquery('#<?php echo $containerId; ?>').val() != '') {
          window.addEvent('keyup', function (e) {
            if (e.key == 'enter') {
              if (this.options[value] != 'null') {
                var url = this.options[value].item_url;
                if (url == 'seeMoreLink') {
                  <?php echo $seeMoreFunctionName ?>();
                } else {
                  window.location.href = url;
                }
              }
            }
          });
        }    
      }
    });
  });

  function <?php echo $pageResultFunctionName; ?>(url, label) {

    if (label != '') {
      scriptJquery('<?php echo '#'.$containerId; ?>').val(label);
      if (scriptJquery('<?php echo '#'.$showDefaultContentId; ?>'))
        scriptJquery('<?php echo '#'.$showDefaultContentId; ?>').css('display','none');
    }
    if (url != 'null') {
      if (url == 'seeMoreLink') {
<?php echo $seeMoreFunctionName ?>();
      } else {
        window.location.href = url;
      }
    }
  }

  function <?php echo $seeMoreFunctionName ?>() {

    scriptJquery('#sitepwa_search_choice_stop_event').off('click');
    var url = '<?php echo $this->url(array('controller' => 'search', 'action' => 'index'), 'default', true); ?>' + '?query=' + encodeURIComponent(scriptJquery('<?php echo '#'.$containerId; ?>').value) + '&type=' + 'all';

    var searchLocationElement = scriptJquery('#searchLocation');
    if (searchLocationElement && searchLocationElement.value != 0 && searchLocationElement.value != '') {
      url = url + '&searchLocation=' + scriptJquery('#searchLocation').val();
    }

    window.location.href = url;
  }
</script>
