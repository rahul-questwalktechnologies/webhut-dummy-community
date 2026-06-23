<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: form-search.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2><?php echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?></h2>
<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<h3>
    <?php echo $this->translate("Search Form Settings") ?>
</h3>

<p>
    <?php echo $this->translate("This page lists all the fields which will be displayed to the users in the search form widget at 'Documents Home', 'Browse Documents' and 'My Documents'. Below, you can set the sequence of items in the order in which they should appear to users in the search form. To do so, drag-and-drop the items vertically and click on 'Save Order' to save the sequence. You can also hide / display the individual fields in this search form.") ?>
</p>

<br />

<form id='saveorder_form' method='post' action='<?php echo $this->url(array('action' => 'form-search')) ?>' style="overflow:hidden;">
    <input type='hidden'  name='order' id="order" value=''/>
    <div class="seaocore_admin_order_list" style="width:50%;">
        <div class="list_head">     
            <div style="width:45%;">
                <?php echo $this->translate("Item Label") ?>
            </div>
            <div style="width:45%;" class="admin_table_centered">
                <?php echo $this->translate("Hide / Display") ?>
            </div>
        </div>
        <div id='order-element'>
            <ul>
                <?php $count = 1;?>
                <?php foreach ($this->searchForm as $item) : ?>
                    <li id="field_<?php echo $count?>">
                        <input type='hidden'  name='order[]' value='<?php echo $item->searchformsetting_id; ?>'>
                        <div style="width:45%;">
                            <?php echo $this->translate($item->label) ?>
                        </div>
                        <div style="width:45%;" class="admin_table_centered">
                            <?php if ($item->display == 1): ?>
                                <?php echo $this->htmlLink(array('route' => 'default', 'module' => 'document', 'controller' => 'admin-settings', 'action' => 'diplay-form', 'id' => $item->searchformsetting_id, 'display' => 0), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/approved.gif', '', array('title' => $this->translate('Hide')))); ?>
                            <?php else: ?>
                                <?php echo $this->htmlLink(array('route' => 'default', 'module' => 'document', 'controller' => 'admin-settings', 'action' => 'diplay-form', 'id' => $item->searchformsetting_id, 'display' => 1), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/disapproved.gif', '', array('title' => $this->translate('Display')))); ?>
                            <?php endif; ?>
                        </div>
                    </li>
                    <?php $count = $count + 1;?>
                <?php endforeach; ?>
            </ul>
        </div>
    </div>
</form>
<br />
<button onClick="javascript:saveOrder(true);" type='submit' class="clear">
    <?php echo $this->translate("Save Order") ?>
</button>

<script type="text/javascript">

    var saveFlag = false;
    var origOrder;
    var changeOptionsFlag = false;

    function saveOrder(value) {
        saveFlag = value;
        var finalOrder = [];
        var li = scriptJquery('#order-element').find('li');
        for (i = 1; i <= li.length; i++)
            finalOrder.push(li[i]);
        scriptJquery("#order").val(finalOrder);

        scriptJquery('#saveorder_form').submit();
    }

    window.addEventListener('DOMContentLoaded', function () {
        var initList = [];
        var li = scriptJquery('#order-element').find('li');
        for (i = 1; i <= li.length; i++)
            initList.push(li[i]);
        origOrder = initList;
        var temp_array = scriptJquery('#order-element').find('ul');
        temp_array.innerHTML = initList;
        createSortable(temp_array)
    });

    function reorder(e) {
      e = document.getElementById(e[0]);
      var steps = e.parentNode.childNodes;
      var ordering = {};
      var i = 1;
      for (var step in steps)
      {
        var child_id = steps[step].id;
        if (child_id == undefined) 
        {
          continue;
        }
        if (child_id.substr(0,6) == 'field_')
        {
          ordering[child_id] = i;
          i++;
        }
      }
    }

    function createSortable(temp_array) {
      SortablesInstance = scriptJquery('#order-element').children().sortable({
        stop: function( event, ui ) {
          let ids = [];
          scriptJquery('#order-element').children().children().each(function() {
            const id = scriptJquery(this).attr('id');
            if(id) ids.push(id);
          });
          reorder(ids)
        }
      });  
    }

    window.onbeforeunload = function (event) {
        var finalOrder = [];
        var li = scriptJquery('#order-element').find('li');
        for (i = 1; i <= li.length; i++)
            finalOrder.push(li[i]);

        for (i = 0; i <= li.length; i++) {
            if (finalOrder[i] != origOrder[i])
            {
                changeOptionsFlag = true;
                break;
            }
        }
    }
</script>