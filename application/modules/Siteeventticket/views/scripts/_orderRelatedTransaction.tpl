<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventticket
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _orderRelatedTransaction.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
//     Asset.css('<?php echo $this->layout()->staticBaseUrl
//  . 'application/modules/Siteeventticket/externals/styles/style_siteeventticket.css'
// ?>');
</script>

<?php
$this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteeventticket/externals/styles/style_siteeventticket.css'); ?>

<?php if (empty($this->call_same_action)) : ?>
    <div class="clr">
        <p class="mbot10"><?php echo $this->translate("Here, you can browse and search through the transactions for your event's ticket sales."); ?></p>
        <div class="seaocore_searchform_criteria seaocore_searchform_criteria_horizontal">
            <form method="post" class="field_search_criteria" id="filter_form">
                <div>
                    <ul>
                        <li>
                            <span><label><?php echo $this->translate("Buyer's Name") ?></label></span>
                            <input type="text" name="username" id="username"/> 
                        </li>      
                        <li id="integer-wrapper">
                            <?php
                            //MAKE THE STARTTIME AND ENDTIME FILTER
                            $starttime = $this->locale()->toDateTime(time());
                            $attributes = array();
                            $attributes['dateFormat'] = $this->locale()->useDateLocaleFormat(); //'ymd';
                            $attributes['is_ajax'] = 1;

                            $form = new Seaocore_Form_Element_DatepickerCalendarDateTime('starttime');
                            $attributes['options'] = $form->getMultiOptions();
                            $attributes['id'] = 'starttime';

                            if (!empty($this->starttime)) :
                                $attributes['starttimeDate'] = $this->starttime;
                            endif;

                            echo '<label>' . $this->translate('Duration') . '</label>';
                            echo '<div class="siteevent_transactions_integers">';
                            echo $this->formCalendarDateTimeElement('starttime', $starttime, array_merge(array('label' => 'From'), $attributes), $attributes['options']);
                            if (!empty($this->endtime)) :
                                $attributes['endtimeDate'] = $this->endtime;
                            endif;
                            $attributes['starttimeDate'] = '';
                            echo $this->formCalendarDateTimeElement('endtime', $starttime, array_merge(array('label' => 'To'), $attributes), $attributes['options']);
                            echo '</div>';
                            ?>
                        </li>
                        <li id="integer-wrapper">
                            <label><?php echo $this->translate("Order Total") ?></label>
                            <div class="form-element">
                                <input type="text" name="order_min_amount" id="order_min_amount" placeholder="min"/>
                            </div>
                            <div class="form-element">
                                <input type="text" name="order_max_amount" id="order_max_amount" placeholder="max"/> 	      
                            </div>
                        </li>
    <?php if (!empty($this->eventEnabledgateway)) : ?>
                            <li id="integer-wrapper">
                                <label><?php echo $this->translate("Payment Gateway") ?></label>
                                <div class="form-element">
                                    <select id="gateway" name="gateway">
                                        <option value="0"></option>
                                        <?php foreach ($this->eventEnabledgateway as $key => $gateway) : ?>
                                            <?php if ($key == 'paypal') : ?>
                                                <?php $gatewayName = $this->translate('PayPal'); ?>
                                                <?php $gatewayValue = 1; ?>
                                            <?php elseif ($key == 'cheque') : ?>
                                                <?php $gatewayName = $this->translate('By Cheque'); ?>
                                                <?php $gatewayValue = 3; ?>
                                            <?php elseif ($key == 'cod') : ?>
                                                <?php $gatewayName = $this->translate('Pay at the Event'); ?>
                                                <?php $gatewayValue = 4; ?>
                                            <?php elseif ($key == 'bank'): ?>
                                                <?php $gatewayName = $this->translate('Bank'); ?>
                                                <?php $gatewayValue = 15; ?>
                                            <?php elseif (Engine_Api::_()->hasModuleBootstrap('sitegateway')) : ?>
                                                <?php $gateway = Engine_Api::_()->sitegateway()->getGatewayColumn(array('fetchRow' => true, 'plugin' => 'Sitegateway_Plugin_Gateway_'.ucfirst($key)));?>
                                                <?php $gatewayName = $this->translate($gateway->title); ?>
                                                <?php $gatewayValue =  $gateway->gateway_id; ?>
                                            <?php endif; ?>
                                            <option id="<?php echo $key ?>" value="<?php echo $gatewayValue ?>"><?php echo $gatewayName ?></option>
        <?php endforeach; ?>
                                    </select>
                                </div>
                            </li>
    <?php endif; ?>
                        <li class="clear mtop10">
                            <button type="submit" name="search" ><?php echo $this->translate("Search") ?></button>        
                        </li>
                        <li>
                            <span id="search_spinner"></span>
                        </li>
                    </ul>
                </div>
            </form>
        </div>


        <div id="manage_order_pagination">  <?php endif; ?>
            <?php if ($paginationCount): ?>
            <div class="mbot5">
            <?php echo $this->translate('%s transaction(s) found.', $this->total_item) ?>
            </div>
            <?php endif; ?>
        <div id="manage_order_tab">
<?php if ($paginationCount): ?>
                <div class="siteevent_detail_table">
                    <table>
                        <tr class="siteevent_detail_table_head">
                            <th class="txt_center"><?php echo $this->translate('Id') ?></th>
                            <th class="txt_center"><?php echo $this->translate('Order Id') ?></th>
                            <th><?php echo $this->translate('Buyer') ?></th>
                            <th><?php echo $this->translate('Gateway') ?></th>
                            <th class="txt_center"><?php echo $this->translate('Payment') ?></th>
                            <th class="txt_right"><?php echo $this->translate('Order Total') ?></th>
                            <th><?php echo $this->translate('Date') ?></th>
                            <th class="txt_center"><?php echo $this->translate('Options') ?></th>
                        </tr>	
    <?php foreach ($this->paginator as $item): ?>
                            <tr>
                                <td class="txt_center"><?php echo $item->transaction_id; ?></td>
                                <td class="txt_center"><a href="javascript:void(0)" onclick="manage_event_dashboard(55, 'view/order_id/<?php echo $item->order_id; ?>', 'order')"><?php echo "#" . $item->order_id; ?></a></td>
                                <td>
                                    <?php if ($item->user_id) : ?>
                                        <?php $user = Engine_Api::_()->getItem('user', $item->user_id); ?>
                                        <?php echo $this->htmlLink($user->getHref(), $user->getTitle()) ?>
        <?php endif; ?>
                                </td>
                                <td>
                                    <?php $paymentMethod = Engine_Api::_()->siteeventticket()->getGatwayName($item->gateway_id); echo $this->translate($paymentMethod);?>
                                </td>
                                <td class="txt_center">
                                    <?php if ($item->payment_status != 'active'): ?>
                                        <?php echo $this->translate("No") ?>
                                    <?php else: ?>
                                        <?php echo $this->translate("Yes") ?>
        <?php endif; ?>
                                </td>
                                <td class="txt_right"><?php echo Engine_Api::_()->siteeventticket()->getPriceWithCurrency($item->grand_total); ?></td>
                                <td><?php echo gmdate('M d,Y, g:i A', strtotime($item->date)); ?></td>
                                <td class="event_actlinks txt_center">
                                    <a href="javascript:void(0)" onclick="Smoothbox.open('<?php echo $this->url(array('module' => 'siteeventticket', 'controller' => 'order', 'action' => 'view-order-transaction-detail', 'grand_total' => $item->grand_total, 'event_id' => $this->event_id, 'transaction_id' => $item->transaction_id, 'order_id' => $item->order_id, 'payment_gateway' => $item->gateway_id, 'payment_type' => $item->type, 'payment_state' => $item->state, 'date' => $item->date, 'gateway_transaction_id' => $item->gateway_transaction_id), 'default', true) ?>')" class="siteevent_icon_detail" title="<?php echo $this->translate("details") ?>" ></a>
                                </td>
                            </tr>
    <?php endforeach; ?>
                    </table>
                </div>
            </div>
            <div class="clr dblock siteeventticket_data_paging">
                <div id="event_manage_order_previous" class="paginator_previous siteeventticket_data_paging_link">
                    <?php
                    echo $this->htmlLink('javascript:void(0);', $this->translate('Previous'), array(
                        'onclick' => '',
                        'class' => 'buttonlink icon_previous'
                    ));
                    ?>
                    <span id="manage_spinner_prev"></span>
                </div>

                <div id="event_manage_order_next" class="paginator_next siteeventticket_data_paging_link">
                    <span id="manage_spinner_next"></span>
                    <?php
                    echo $this->htmlLink('javascript:void(0);', $this->translate('Next'), array(
                        'onclick' => '',
                        'class' => 'buttonlink_right icon_next'
                    ));
                    ?>
                </div>

                    <?php else: ?>
                <div class="tip"><span>
                <?php echo $this->translate('There are no transactions to show yet.') ?>
                    </span></div>
        <?php endif; ?>
        </div>
<?php if (empty($this->call_same_action)) : ?>
        </div>
    </div>
<?php endif; ?>

<script type="text/javascript">

    en4.core.runonce.add(function () {

        const CALENDER_DATE_FORMAT = "dd/mm/yy";
        const startDateEl = scriptJquery('#starttime-date');
        const endDateEl = scriptJquery('#endtime-date');

        startDateEl.attr('type', 'text').datepicker({
          dateFormat: CALENDER_DATE_FORMAT,
          minDate: startDateEl.val()
        }).on('change', function(ev) {
          endDateEl.datepicker('option', 'minDate', startDateEl.val());
        });

        endDateEl.attr('type', 'text').datepicker({
          dateFormat: CALENDER_DATE_FORMAT,
          minDate: endDateEl.val()
        }).on('change', function(ev) {
          startDateEl.datepicker('option', 'maxDate', endDateEl.val());
        });
scriptJquery('.ui-datepicker-trigger').find('img').attr('src','/application/modules/Seaocore/externals/images/calendar.gif');
<?php if (!empty($this->newOrderStatus)) : ?>
            scriptJquery('#order_status').selectedIndex = <?php echo $this->newOrderStatus ?>;
<?php endif; ?>
        var anchor = scriptJquery('#manage_order_tab').parent();
<?php if ($paginationCount): ?>
            scriptJquery('#event_manage_order_previous').css('display','<?php echo ( $this->paginator->getCurrentPageNumber() == 1 ? 'none' : '' ) ?>');
            scriptJquery('#event_manage_order_next').css('display','<?php echo ( $this->paginator->count() == $this->paginator->getCurrentPageNumber() ? 'none' : '' ) ?>');
            scriptJquery('#event_manage_order_previous').off('click').on('click', function () {
                scriptJquery('#manage_spinner_prev').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Siteeventticket/externals/images/loading.gif" />');
                var tempManagePaginationUrl = '<?php echo $this->url(array('action' => 'manage', 'event_id' => $this->event_id, 'type' => 'index', 'menuId' => 55, 'method' => 'manage-order', 'page' => $this->paginator->getCurrentPageNumber() - 1), 'siteeventticket_order', true); ?>';
                if (tempManagePaginationUrl && typeof history.pushState != 'undefined') {
                    history.pushState({}, document.title, tempManagePaginationUrl);
                }
                en4.core.request.send(scriptJquery.ajax({
                    dataType: 'html',
                    url: en4.core.baseUrl + 'siteeventticket/order/manage/event_id/' + <?php echo sprintf('%d', $this->event_id) ?>,
                    method: 'post',
                    data: {
                        format: 'html',
                        search: 1,
                        subject: en4.core.subject.guid,
                        call_same_action: 1,
                        username: scriptJquery('#username').val(),
                        order_min_amount: scriptJquery('#order_min_amount').val(),
                        order_max_amount: scriptJquery('#order_max_amount').val(),
                        gateway: scriptJquery('#gateway').val(),
                        starttime: scriptJquery('#calendar_output_span_starttime-date').html(),
                        endtime: scriptJquery('#calendar_output_span_endtime-date').html(),
                        event_id: <?php echo sprintf('%d', $this->event_id) ?>,
                        page: <?php echo sprintf('%d', $this->paginator->getCurrentPageNumber() - 1) ?>
                    },
                    success: function (responseHTML) {
                        scriptJquery('#manage_spinner_prev').html('');
                    }
                }), {
                    'element': anchor
                })
            });

            scriptJquery('#event_manage_order_next').off('click').on('click', function () {
                scriptJquery('#manage_spinner_next').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Siteeventticket/externals/images/loading.gif" />');
                var tempManagePaginationUrl = '<?php echo $this->url(array('action' => 'manage', 'event_id' => $this->event_id, 'type' => 'index', 'menuId' => 55, 'method' => 'manage-order', 'page' => $this->paginator->getCurrentPageNumber() + 1), 'siteeventticket_order', true); ?>';
                if (tempManagePaginationUrl && typeof history.pushState != 'undefined') {
                    history.pushState({}, document.title, tempManagePaginationUrl);
                }

                en4.core.request.send(scriptJquery.ajax({
                    dataType:'html',
                    url: en4.core.baseUrl + 'siteeventticket/order/manage/event_id/' + <?php echo sprintf('%d', $this->event_id) ?>,
                    method: 'post',
                    data: {
                        format: 'html',
                        search: 1,
                        subject: en4.core.subject.guid,
                        call_same_action: 1,
                        username: scriptJquery('#username').val(),
                        order_min_amount: scriptJquery('#order_min_amount').val(),
                        order_max_amount: scriptJquery('#order_max_amount').val(),
                        gateway: scriptJquery('#gateway').val(),
                        starttime: scriptJquery('#calendar_output_span_starttime-date').html(),
                        endtime: scriptJquery('#calendar_output_span_endtime-date').html(),
                        event_id: <?php echo sprintf('%d', $this->event_id) ?>,
                        page: <?php echo sprintf('%d', $this->paginator->getCurrentPageNumber() + 1) ?>
                    },
                    success: function (responseHTML) {
                        scriptJquery('#manage_spinner_next').html('');

                    }
                }), {
                    'element': anchor
                })
            });
<?php endif; ?>

        scriptJquery('#filter_form').off('submit').on('submit', function (e) {
            e.stopPropagation();
            scriptJquery('#search_spinner').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Siteeventticket/externals/images/loading.gif" />');

            en4.core.request.send(scriptJquery.ajax({
                dataType: 'html',
                url: en4.core.baseUrl + "siteeventticket/order/event-transaction/tab/<?php echo $this->tab ?>",
                method: 'POST',
                data: {
                    search: 1,
                    subject: en4.core.subject.guid,
                    call_same_action: 1,
                    username: scriptJquery('#username').val(),
                    order_min_amount: scriptJquery('#order_min_amount').val(),
                    order_max_amount: scriptJquery('#order_max_amount').val(),
                    gateway: scriptJquery('#gateway').val(),
                    starttime: scriptJquery('#calendar_output_span_starttime-date').html(),
                    endtime: scriptJquery('#calendar_output_span_endtime-date').html(),
                    event_id: <?php echo sprintf('%d', $this->event_id) ?>
                },
                success: function (responseHTML) {
                    scriptJquery('#search_spinner').html('');
                }
            }), {
                'element': anchor
            })
        });
    });
</script>