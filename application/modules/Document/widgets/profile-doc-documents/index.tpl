<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">

    var tagProfileDocumentAction = function (tag) {
        var form = scriptJquery('#filter_form_profile_document');
        form.find('#tag').val(tag);
        scriptJquery('#filter_form_profile_document').submit();
    };

    var viewer = <?php echo $this->viewer_id; ?>;
    var document_rate_previous = <?php echo $this->document->rating; ?>;
    var document_id = <?php echo $this->document->document_id; ?>;
    var document_total_rating = <?php echo $this->rating_count; ?>;
    var document_rated = '<?php echo $this->document_rated; ?>';
    var check_rating = 0;
    var current_total_rate;
    var rating_var = '<?php echo $this->string()->escapeJavascript($this->translate(" rating")) ?>';


    function rate(rating) {
        scriptJquery('#rating_text').html( "<?php echo $this->translate('Thank you for rating to this document!');?>");
        for (var x = 1; x <= 5; x++) {
            scriptJquery('#rate_' + x).attr('onclick', '');
        }
        en4.core.request.send(scriptJquery.ajax({
            'format': 'json',
            'url': '<?php echo $this->url(array('module' => 'document', 'controller' => 'index', 'action' => 'rating'), 'default', true) ?>',
            'data': {
                'format': 'json',
                'rating': rating,
                'document_id': document_id
            },
            'beforeSend': function () {
                document_rated = 1;
                document_total_rating = document_total_rating + 1;
                document_rate_previous = (document_rate_previous + rating) / document_total_rating;
                document_set_rating();
            },
            'success': function (responseJSON)
            {
                scriptJquery('#rating_text').html( responseJSON[0].total + rating_var );
                current_total_rate = responseJSON[0].total;
                check_rating = 1;
            }
        }));

    }

    function document_rating_out() {
        scriptJquery('#rating_text').html( " <?php echo $this->translate(array('%s rating', '%s ratings', $this->rating_count), $this->locale()->toNumber($this->rating_count)) ?>" );
        if (document_rate_previous != 0) {
            document_set_rating();
        } else {
            for (var x = 1; x <= 5; x++) {
                scriptJquery('#rate_' + x).attr('class', 'rating_star_big_generic rating_star_big_disabled');
            }
        }
    }

    function document_set_rating() {
        var rating = document_rate_previous;
        if (check_rating == 1) {
            if (current_total_rate == 1) {
                scriptJquery('#rating_text').html( current_total_rate + rating_var );
            } else {
                scriptJquery('#rating_text').html( current_total_rate + rating_var );
            }
        } else {
            scriptJquery('#rating_text').html( "<?php echo $this->translate(array('%s rating', '%s ratings', $this->rating_count), $this->locale()->toNumber($this->rating_count)) ?>" );
        }
        for (var x = 1; x <= parseInt(rating); x++) {
            scriptJquery('#rate_' + x).attr('class', 'rating_star_big_generic rating_star_big');
        }

        for (var x = parseInt(rating) + 1; x <= 5; x++) {
            scriptJquery('#rate_' + x).attr('class', 'rating_star_big_generic rating_star_big_disabled');
        }

        var remainder = Math.round(rating) - rating;
        if (remainder <= 0.5 && remainder != 0) {
            var last = parseInt(rating) + 1;
            scriptJquery('#rate_' + last).attr('class', 'rating_star_big_generic rating_star_big_half');
        }
    }

    function document_rating_over(rating) {
        if (document_rated == 1) {
            scriptJquery('#rating_text').html("<?php echo $this->translate('you have already rated this document');?>");
            //document_set_rating();
        } else if (viewer == 0) {
            scriptJquery('#rating_text').html("<?php echo $this->translate('Only logged-in user can rate');?>");
        } else {
            scriptJquery('#rating_text').html( "<?php echo $this->translate('Please click to rate'); ?>");
            for (var x = 1; x <= 5; x++) {
                if (x <= rating) {
                    scriptJquery('#rate_' + x).attr('class', 'rating_star_big_generic rating_star_big');
                } else {
                    scriptJquery('#rate_' + x).attr('class', 'rating_star_big_generic rating_star_big_disabled');
                }
            }
        }
    }

    en4.core.runonce.add(document_set_rating);
</script>

<form id='filter_form_profile_document' method='get' action='<?php echo $this->url(array('action' => 'browse'), 'document_browse', true) ?>'>
    <input type="hidden" id="tag" name="tag" value=""/>
</form>

<div class="seaocore_gutter_view">
    <div class='seaocore_gutter_view_title'>

        <h3>
            <?php
            $item_title = Engine_Api::_()->document()->truncateText($this->document->document_title, $this->widgetSettings['truncation']);
            ?>
            <?php echo $this->htmlLink($this->document->getHref(), $item_title, array('title' => $this->document->document_title)) ?>
            <?php if ($this->document->approved != 1): ?>
                <?php echo $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/disapproved.gif', '', array('class' => 'fright', 'title' => $this->translate('Not Approved'))) ?>
            <?php endif; ?>
        </h3>

        <?php if (!empty($this->viewer_id) && $this->can_rate == 1): ?>
            <div id="document_rating" class="rating document_rating" onmouseout="document_rating_out();">
                <span id="rate_1" <?php if (!$this->document_rated && $this->viewer_id): ?>onclick="rate(1);"<?php endif; ?> onmouseover="document_rating_over(1);"></span>
                <span id="rate_2" <?php if (!$this->document_rated && $this->viewer_id): ?>onclick="rate(2);"<?php endif; ?> onmouseover="document_rating_over(2);"></span>
                <span id="rate_3" <?php if (!$this->document_rated && $this->viewer_id): ?>onclick="rate(3);"<?php endif; ?> onmouseover="document_rating_over(3);"></span>
                <span id="rate_4" <?php if (!$this->document_rated && $this->viewer_id): ?>onclick="rate(4);"<?php endif; ?> onmouseover="document_rating_over(4);"></span>
                <span id="rate_5" <?php if (!$this->document_rated && $this->viewer_id): ?>onclick="rate(5);"<?php endif; ?> onmouseover="document_rating_over(5);"></span>
                <span id="rating_text" class="rating_text"><?php echo $this->translate('click to rate'); ?></span>
            </div>
        <?php endif; ?>
    </div>

    <div class="seaocore_gutter_view_stat">

        <?php echo $this->timestamp($this->document->creation_date); ?>


    </div>
    <div class="seaocore_gutter_view_stat"> 

        <?php echo $this->postedBy($this->document); ?>

        <?php
        if (!empty($this->document->category_id)) {
            echo '-';
        }
        ?>
        <?php if ($this->category_name != '' && $this->subcategory_name == '') : ?>
            <?php echo $this->translate('Category:'); ?>
            <?php echo $this->htmlLink($this->url(array('category_id' => $this->document->category_id, 'categoryname' => Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($this->category_name)), 'document_browse'), $this->translate($this->category_name)) ?>
        <?php elseif ($this->category_name != '' && $this->subcategory_name != ''): ?> 
            <?php echo $this->translate('Category:'); ?>
            <?php echo $this->htmlLink($this->url(array('category_id' => $this->document->category_id, 'categoryname' => Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($this->category_name)), 'document_browse'), $this->translate($this->category_name)) ?>
            <?php
            if (!empty($this->category_name)): echo '&raquo;';
            endif;
            ?>      
            <?php echo $this->htmlLink($this->url(array('category_id' => $this->document->category_id, 'categoryname' => Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($this->category_name), 'subcategory_id' => $this->document->subcategory_id, 'subcategoryname' => Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($this->subcategory_name)), 'document_browse'), $this->translate($this->subcategory_name)) ?>
            <?php if (!empty($this->subsubcategory_name)): echo '&raquo;'; ?>
                <?php echo $this->htmlLink($this->url(array('category_id' => $this->document->category_id, 'categoryname' => Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($this->category_name), 'subcategory_id' => $this->document->subcategory_id, 'subcategoryname' => Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($this->subcategory_name), 'subsubcategory_id' => $this->document->subsubcategory_id, 'subsubcategoryname' => Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($this->subsubcategory_name)), 'document_browse'), $this->translate($this->subsubcategory_name)) ?>
            <?php endif; ?>
        <?php endif; ?>

        <?php if (engine_count($this->documentTags)): ?>
            - <?php echo $this->translate("Tags:"); ?> 
            <?php foreach ($this->documentTags as $tag): ?>
                <a href='javascript:void(0);' onclick='javascript:tagProfileDocumentAction(<?php echo $tag->getTag()->tag_id; ?>);'>#<?php echo $tag->getTag()->text ?></a>&nbsp;
            <?php endforeach; ?>
        <?php endif; ?>
        <?php //if (engine_in_array('comment', $this->documentOption)) : ?>
        <?php $count = $this->locale()->toNumber($this->document->comment_count); ?>
        <?php $countText = $this->translate(array('%s comment', '%s comments', $this->document->comment_count), $count); ?>
        <span class="seaocore_icon_comment" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
        </span> 
        <?php //endif; ?>
        <?php //if (engine_in_array('view', $this->documentOption)) : ?>
        <?php $count = $this->locale()->toNumber($this->document->views); ?>
        <?php $countText = $this->translate(array('%s view', '%s views', $this->document->views), $count); ?>
        <span class="seaocore_icon_view" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
        </span> 
        <?php //endif; ?>
        <?php //if (engine_in_array('like', $this->documentOption)) : ?>
        <?php $count = $this->locale()->toNumber($this->document->like_count); ?>
        <?php $countText = $this->translate(array('%s like', '%s likes', $this->document->like_count), $count); ?>
        <span class="seaocore_icon_like" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
        </span>
        <?php //endif; ?>
    </div>

    <div class="seaocore_gutter_view_body">
        <?php echo $this->document->document_description ?>
    </div>

    <div>
        <?php $custom_field_values = $this->fieldValueLoop($this->document, $this->fieldStructure); ?>
        <?php echo htmlspecialchars_decode($custom_field_values); ?>
    </div>

    <?php if ($this->document->google_file_id): ?>
        <div style="margin-top:20px;">
            <?php echo '<iframe src="https://docs.google.com/file/d/' . $this->document->google_file_id . '/preview" width="100%" height="' . $this->documentViewerHeight . '"></iframe>'; ?>
        </div>
    <?php else: ?>
        <div class="tip">
            <span>
                <?php echo $this->translate("This document does not exists."); ?>
            </span>
        </div>
    <?php endif; ?>

    <div class="documents_user_options">	
        <p>
            <?php if (!empty($this->viewer_id) && !empty($this->can_download) && $this->link && $this->document->download_allow && $this->view_download): ?>
                <?php
                echo $this->htmlLink($this->link, $this->translate('Download'), array(
                    'class' => 'buttonlink seaocore_download_icon', 'target' => '_blank'))
                ?>
            <?php endif; ?>

            <?php if (!empty($this->viewer_id) && !empty($this->can_email) && $this->document->email_allow == 1 && $this->document->status == 1 && $this->view_email): ?>
                <?php
                echo $this->htmlLink(array('route' => 'default', 'module' => 'document', 'controller' => 'index', 'action' => 'email', 'id' => $this->document->document_id), $this->translate('Email Document'), array(
                    'class' => 'buttonlink smoothbox seaocore_email_icon',
                ))
                ?>
            <?php endif; ?>	

            <?php if (!empty($this->viewer_id) && $this->can_share == 1 && $this->document->status == 1 && $this->document->draft != 1 && $this->document->approved == 1): ?>
                <?php echo $this->htmlLink(Array('module' => 'activity', 'controller' => 'index', 'action' => 'share', 'route' => 'default', 'type' => 'document', 'id' => $this->document->getIdentity(), 'format' => 'smoothbox'), $this->translate("Share"), array('class' => 'smoothbox buttonlink seaocore_icon_share')); ?>
            <?php endif; ?>

            <?php if ($this->can_report == 1 && !empty($this->viewer_id)): ?>
                <?php echo $this->htmlLink(Array('module' => 'core', 'controller' => 'report', 'action' => 'create', 'route' => 'default', 'subject' => $this->document->getGuid(), 'format' => 'smoothbox'), $this->translate("Report"), array('class' => 'smoothbox buttonlink seaocore_icon_report')); ?>
            <?php endif; ?>

            <?php if ($this->can_edit): ?>
                <?php
                if ($this->document->draft == 1)
                    echo $this->htmlLink(array('route' => 'document_publish', 'document_id' => $this->document->document_id), $this->translate('Publish Document'), array(
                        'class' => 'buttonlink smoothbox icon_document_publish'))
                    ?>
            <?php endif; ?>
        </p>
    </div>
    <?php if (!empty($this->can_social_share) && !empty($this->code)): ?>
        <div class="document_progile_socialshare">
            <?php echo $this->code; ?>
        </div>
    <?php endif; ?>
</div>

<?php if (!empty($this->can_comment_like)): ?>
    <?php Engine_Api::_()->core()->clearSubject('user'); ?>
    <?php Engine_Api::_()->core()->setSubject($this->document); ?>
    <?php
    include_once APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/_listComment.tpl';
    ?>
    <?php Engine_Api::_()->core()->clearSubject('document'); ?>
    <?php Engine_Api::_()->core()->setSubject($this->user); ?>
<?php endif; ?>