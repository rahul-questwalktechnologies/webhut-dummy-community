<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: invite.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if ($this->count > 0 || $this->isLeader): ?>
    <?php
    $this->headLink()
            ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteeventprofile.css')
    ?>

    <?php
//put event admin check here.
    if ($this->isLeader) {
        $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
        $headScript = new Zend_View_Helper_HeadScript();
        $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
    }
    ?>
    <script type="text/javascript">
        en4.core.runonce.add(function() {
            if (scriptJquery('#selectall').length)
                scriptJquery('#selectall').on('click', function(event) {
                    var el = scriptJquery('#'+event.target);
                    scriptJquery('input[type=checkbox]').prop('checked', el.children('checked'));
                });
        });
    </script>

    <script type="text/javascript">

        window.addEventListener('DOMContentLoaded', function() {
            if (scriptJquery('#user_ids').length) {
                scriptJquery('#toValues-wrapper').attr('style','display:none');
            }
        });

    // Populate data
        var maxRecipients = <?php echo sprintf("%d", $this->maxRecipients) ?> || 10;
        var to = {
            id: false,
            type: false,
            guid: false,
            title: false
        };
        var isPopulated = false;

        <?php if (!empty($this->isPopulated) && !empty($this->toObject)): ?>
            isPopulated = true;
            to = {
                id: <?php echo sprintf("%d", $this->toObject->getIdentity()) ?>,
                type: '<?php echo $this->toObject->getType() ?>',
                guid: '<?php echo $this->toObject->getGuid() ?>',
                title: '<?php echo $this->string()->escapeJavascript($this->toObject->getTitle()) ?>'
            };
        <?php endif; ?>

        function removeFromToValue(id) {
            // code to change the values in the hidden field to have updated values
            // when recipients are removed.
            var toValues = scriptJquery('#toValues').val();
            var toValueArray = toValues.split(",");
            var toValueIndex = "";

            var checkMulti = id.search(/,/);
            if (toValueArray.length == 1) {
                scriptJquery('#toValues-wrapper').attr('style','display:none');
            }
            // check if we are removing multiple recipients
            if (checkMulti != -1) {
                var recipientsArray = id.split(",");
                for (var i = 0; i < recipientsArray.length; i++) {
                    removeToValue(recipientsArray[i], toValueArray);
                }
            }
            else {
                removeToValue(id, toValueArray);
            }

            // hide the wrapper for usernames if it is empty
            if (scriptJquery('#toValues').val() == "") {
                scriptJquery('#toValues-wrapper').css('height', '0');
            }

            scriptJquery('#user_ids').prop('disabled',false);
        }

        function removeToValue(id, toValueArray) {
            for (var i = 0; i < toValueArray.length; i++) {
                if (toValueArray[i] == id)
                    toValueIndex = i;
            }

            toValueArray.splice(toValueIndex, 1);
            scriptJquery('#toValues').val(toValueArray.join());
        }

        en4.core.runonce.add(function() {
            if (scriptJquery('#user_ids').length) {


                var contentAutocomplete =scriptJquery('#user_ids').selectize({


                maxItems: 10,
                valueField: 'label',
                labelField: 'label',
                searchField: 'label',
                create: true,
                    render: {
                    option: function(token, escape) {
                            if (typeof token.label != 'undefined') {
                                 var content = '';
                                        content = content + `
                                   <li class="selectize-search" >
                                   ${token.photo}
                                   <div>
                                   ${token.label}
                                   </div>
                                   <input type="hidden" value="${token}"/>
                                   </li>
                                    `;
                                return content;
                            }
                        }
                   },
                   onItemAdd: function(value, $item) {
                    var current_values = scriptJquery('#toValues').val();
                    if(!current_values) current_values = this.options[value].id;
                    else current_values += "," + this.options[value].id;
                    scriptJquery('#toValues').val(current_values);
                    if (scriptJquery('#toValues').val().split(',').length >= 10) {
                        scriptJquery('#editor_title').prop('disabled', true);
                    }
                    if (scriptJquery('#toValues-wrapper').length) {
                        scriptJquery('#toValues-wrapper').attr('style','display:block');
                    }
                },
                    // onPush: function() {
                    //     if (scriptJquery('#toValues-wrapper').length) {
                    //         scriptJquery('#toValues-wrapper').attr('style','display:block');
                    //     }
                    //     if (scriptJquery('#toValues').val().split(',').length >= maxRecipients) {
                    //         scriptJquery('#user_ids').prop('disabled',false);
                    //     }
                    // },
                  load: function(query, callback) {
                    if (!query.length) return callback();
                    scriptJquery.ajax({
                      url: '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'member', 'action' => 'getmembers', 'event_id' => $this->event->event_id, 'occurrence_id' => $this->occurrence_id), 'default', true) ?>',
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

        new Composer.OverText(scriptJquery('#user_ids'), {
            'textOverride': '<?php echo $this->translate('Start typing...') ?>',
            'element': 'label',
            'isPlainText': true,
            'positionOptions': {
                position: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
                edge: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
                offset: {
                    x: (en4.orientation == 'rtl' ? -4 : 4),
                    y: 2
                }
            }
        });
    }
    });

    </script>
    <?php echo $this->form->setAttrib('class', 'global_form_popup siteevent_invite_friend_popup')->render($this) ?>
<?php else: ?>
    <div class="global_form_popup">
        <?php echo $this->translate('You have no friends to invite.'); ?>
        <?php echo $this->htmlLink('javascript:void(0);', $this->translate('Close'), array('onclick' => 'parent.Smoothbox.close();')) ?>
    </div>
<?php endif; ?>