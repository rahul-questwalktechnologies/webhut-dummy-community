<?php 

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitehashtag
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    index.tpl 2016-01-25 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<style type="text/css">
    .sitehashtag-search-box .form-elements input[type="text"] {
        width: <?php echo $this->width;?>px;
        outline: none;
    }
</style>

<script>
function checkValidHashtag(){ 
    var text = scriptJquery('#search').val();
    var patt = /\B(#[^\s[!\"\#$%&'()*+,\-.\/\\:;<=>?@\[\]\^`{|}~]+)/g;
    if(!(patt.test(text))){ 
        scriptJquery('#sitehashtag_error').css('display','block');
        return false;
    }else{
        scriptJquery('#sitehashtag_error').css('display','none');
        return true;
    }
    
    }
</script>

<script type="text/javascript">
en4.core.runonce.add(function()
    {
    var contentAutocomplete = scriptJquery('#search').selectize({
      maxItems: 10,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('action' => 'get-hashtag'), "sitehashtag_general", true) ?>',
          data: { value: query },
          success: function (token) {
            token.forEach((value) => {
                if (typeof token.label != 'undefined' && checkValidHashtag()) {
                        var choice = scriptJquery.crtEle('li', {'class': 'autocompleter-choices', 'id': value.label, 'hashtag_url': value.hashtag_url, onclick: 'javascript:getPageResults("' + value.hashtag_url + '")'}).html(value.photo);
                        scriptJquery.crtEle('div', {'class': 'autocompleter-choice'}).html(value.label).appendTo(choice);
                        // console.log(choice);
                        choice.data('autocompleteChoice', value);
                        choice.appendTo(this.choices);
                        callback(token);

                        // var choice = new Element('li', {'class': 'autocompleter-choices',  'id': token.label, 'hashtag_url': token.hashtag_url, onclick: 'javascript:getPageResultsSearch("' + token.hashtag_url + '")'});
                        // new Element('div', {'html': this.markQueryValue(token.label), 'class': 'autocompleter-choice'}).injectSeaoCustom(choice);
                        // this.addChoiceEvents(choice).injectSeaoCustom(this.choices);
                        // choice.store('autocompleteChoice', token);
                }
            })
          },
          error: function () {
            callback([]);
          }
        });
          }
        });
        
    
        contentAutocomplete.on('onSelection', function(element, selected, value, input) { 
            window.on('keyup', function(e) {
                if (e.key == 'enter') {
                    if (selected.data('autocompleteChoice') != 'null') {
                        var url = selected.data('autocompleteChoice').hashtag_url;
      
                            window.location.href = url;
                        
                    }
                }
            });
        });
    });

    

    function getPageResultsSearch(url) {
        if (url != 'null') {
            window.location.href = url;
        }
    }

</script>

<div class="sitehashtag_quick_search">
    <form id = "global_search_form" class="sitehashtag-search-box" action = "<?php echo $this->baseUrl()."/hashtag";?>" method = "get">
	<div class="form-elements">
            <div class="form-wrapper">
                <div class="form-label">&nbsp;</div>
                <div class="form-element">
                        <input name = 'search' type='text' id = 'search' class = 'text suggested'  autocomplete = "off" <?php if(!empty($this->search)){?> value = "<?php echo $this->search;?>"<?php }?> placeholder="<?php echo $this->translate('Enter Hashtag...');?>">
                </div>
            </div>
            <div class="form-wrapper" id="buttons-wrapper">
                <div id="buttons-label" class="form-label">&nbsp;</div>
                <div id="buttons-element" class="form-element">
                    <button type = "submit" onclick="return checkValidHashtag();">search</button>
                </div>
            </div>
        </div>
    </form> 
</div>   
<div id = "sitehashtag_error" class="seaocore_txt_red mtop10" style="display: none">
    <?php echo $this->translate("Please enter the valid hashtag.");?>
</div>



