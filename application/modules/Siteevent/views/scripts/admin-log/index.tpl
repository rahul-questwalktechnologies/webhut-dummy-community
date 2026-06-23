<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2>
    <?php echo $this->translate('Advanced Events Plugin'); ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'> <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?> </div>
<?php endif; ?>

<h3><?php echo $this->translate("Import History Browser") ?></h3>

<p>
    <?php echo $this->translate("Import history is helpful for troubleshooting and debugging. You can track a complete importing process over here. Select the history you would like to view below.") ?>
</p>

<br />

<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function() {
        var el = scriptJquery('.admin_logs')[0];
        if (el) {
            el.scrollTo(0, el.getScrollSize().y);
        }
        scriptJquery('#clear').on('click', function() {
            if (scriptJquery('#file').children('value').trim() == '') {
                return;
            }
            var url = '<?php echo $this->url() ?>?clear=1';
            url += '&file=' + encodeURI(scriptJquery('#file').children('value'));
            scriptJquery('#filter_form')
                    .attr('action', url)
                    .attr('method', 'POST')
                    .submit();
            ;
        });
        scriptJquery('#download').on('click', function() {
            if (scriptJquery('#file').children('value').trim() == '') {
                return;
            }
            var url = '<?php echo $this->url(array('action' => 'download')) ?>';
            url += '?file=' + encodeURI(scriptJquery('#file').children('value'));
            (new IFrame({
                src: url,
                styles: {
                    display: 'none'
                }
            })).appendTo(document.body);
        });
    });
</script>

<?php if (!empty($this->formFilter)): ?>
    <div class="admin_search">
        <div class="search">
            <?php echo $this->formFilter->render($this) ?>
        </div>
    </div>

    <br />
<?php endif; ?>

<?php if ($this->error): ?>
    <ul class="form-notices">
        <li>
            <?php echo $this->error ?>
        </li>
    </ul>
<?php endif; ?>

<?php if (!empty($this->logText)): ?>

    <div class="admin_logs_container">

        <div class="admin_logs_info">
            <?php
            echo $this->translate(
                    'Showing the last %1$s lines, %2$s bytes from the end. The file\'s size is %3$s bytes.', $this->locale()->toNumber($this->logLength), $this->locale()->toNumber($this->logSize - $this->logOffset), $this->locale()->toNumber($this->logSize)
            )
            ?>
        </div>
        <br />

        <div class="admin_logs">
            <pre><?php echo $this->logText ?></pre>
        </div>

    </div>
<?php endif; ?>