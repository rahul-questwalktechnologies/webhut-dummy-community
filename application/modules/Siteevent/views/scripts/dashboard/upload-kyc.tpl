<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: upload-kyc.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript" >
    //var submitformajax = 1;
</script>

<style>
 
 .siteevent-table{
    width:100%;
    margin-top: 20px;
    border: 1px solid #e3e3e3;
 }   
 .siteevent-table thead tr{
    background: #e3e3e3; 
    color: #000;
    font-weight: bold;
 }
 .siteevent-table tr td{
    padding: 8px;
 }
 .siteevent-table tbody tr td{
    font-size: 11px;
 }

</style>

<?php include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/_DashboardNavigation.tpl'; ?>

<div class="siteevent_dashboard_content">
    <?php echo $this->partial('application/modules/Siteevent/views/scripts/dashboard/header.tpl', array('siteevent' => $this->siteevent)); ?>
    <?php echo $this->form->render($this); ?>
    <?php
    if($this->mangopayuser) :
    $kycDocuments = $this->adminGateway->getService()->getKycdocuments($this->mangoPayUserId);
    if (engine_count($kycDocuments) > 0 && !empty($this->mangoPayUserId)):
        ?>
        <br />
        <h3><?php echo $this->translate("Below you can view the list of KYC documents that you have uploaded for your MangoPay account along with its validation status."); ?></h3>
        <table class="siteevent-table">
        <thead>
           <tr>
                <td>Sn.</td>
                <td>ID</td>
                <td>Creation Date</td>
                <td>Type</td>
                <td>Status</td>
                <td>Tag</td>
                <td>Message</td>
            </tr> 
        </thead>
        <tbody>
           <?php
            foreach ($kycDocuments as $k => $document):
                ?>
                <tr>
                    <td><?= ($k + 1) ?></td>
                    <td><?= $document->Id ?></td>
                    <td><?= date('d-m-Y H:i:s', $document->CreationDate) ?></td>
                    <td><?= $document->Type == 'IDENTITY_PROOF' ? 'Proof of identity' : ($document->Type == 'ADDRESS_PROOF' ? 'Proof of address' : 'Unknown') ?></td>
                    <td><?= $document->Status ?></td>
                    <td><?= $document->Tag ?></td>
                    <td><?= $document->RefusedReasonMessage ?></td>
                </tr>
                <?php
            endforeach;
            endif;
            endif;
            ?> 
        </tbody>
    </table>
    <div id="show_tab_content_child"></div>
</div>
</div>