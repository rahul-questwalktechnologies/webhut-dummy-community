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
<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>
<script type="text/javascript">

    var tagViewDocumentAction = function (tag) {
        var form = scriptJquery('#filter_form_view_document');
        form.find('#tag').val(tag);
        scriptJquery('#filter_form_view_document').submit();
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
        scriptJquery('#rating_text').html("<?php echo $this->translate('Thank you for rating to this document!'); ?>");
        for (var x = 1; x <= 5; x++) {
            scriptJquery('#rate_' + x).attr('onclick', '');
        }
        en4.core.request.send(scriptJquery.ajax({
            'url': '<?php echo $this->url(array('module' => 'document', 'controller' => 'index', 'action' => 'rating'), 'default', true) ?>',
            'dataType': 'json',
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
            scriptJquery('#rating_text').html("<?php echo $this->translate('you have already rated this document'); ?>");
            //document_set_rating();
        } else if (viewer == 0) {
            scriptJquery('#rating_text').html("<?php echo $this->translate('Only logged-in user can rate')?>");
        } else {
            scriptJquery('#rating_text').html("<?php echo $this->translate('Please click to rate'); ?>");
            for (var x = 1; x <= 5; x++) {
                if (x <= rating) {
                    scriptJquery('#rate_' + x).attr('class', 'rating_star_big_generic rating_star_big');
                } else {
                    scriptJquery('#rate_' + x).attr('class', 'rating_star_big_generic rating_star_big_disabled');
                }
            }
        }
    }

    en4.core.runonce.add(document_set_rating);</script>

<form id='filter_form_view_document' method='get' action='<?php echo $this->url(array('action' => 'browse'), 'document_browse', true) ?>'>
    <input type="hidden" id="tag" name="tag" value=""/>
</form>

<div class="seaocore_gutter_view">
    <div class='seaocore_gutter_view_title'>
        <h3><?php echo $this->document->getTitle(); ?></h3>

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
        <?php echo $this->timestamp($this->document->creation_date, array('class' => 'seaocore_icon_date')); ?>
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
            <?php echo $this->htmlLink($this->url(array('category_id' => $this->document->category_id, 'categoryname' => $this->categoryTable->getCategorySlug($this->category_name)), 'document_browse'), $this->translate($this->category_name)) ?>
        <?php elseif ($this->category_name != '' && $this->subcategory_name != ''): ?> 
            <?php echo $this->translate('Category:'); ?>
            <?php echo $this->htmlLink($this->url(array('category_id' => $this->document->category_id, 'categoryname' => $this->categoryTable->getCategorySlug($this->category_name)), 'document_browse'), $this->translate($this->category_name)) ?>
            <?php
            if (!empty($this->category_name)): echo '&raquo;';
            endif;
            ?>      
            <?php echo $this->htmlLink($this->url(array('category_id' => $this->document->category_id, 'categoryname' => $this->categoryTable->getCategorySlug($this->category_name), 'subcategory_id' => $this->document->subcategory_id, 'subcategoryname' => $this->categoryTable->getCategorySlug($this->subcategory_name)), 'document_browse'), $this->translate($this->subcategory_name)) ?>
            <?php if (!empty($this->subsubcategory_name)): echo '&raquo;'; ?>
                <?php echo $this->htmlLink($this->url(array('category_id' => $this->document->category_id, 'categoryname' => $this->categoryTable->getCategorySlug($this->category_name), 'subcategory_id' => $this->document->subcategory_id, 'subcategoryname' => $this->categoryTable->getCategorySlug($this->subcategory_name), 'subsubcategory_id' => $this->document->subsubcategory_id, 'subsubcategoryname' => $this->categoryTable->getCategorySlug($this->subsubcategory_name)), 'document_browse'), $this->translate($this->subsubcategory_name)) ?>
            <?php endif; ?>
        <?php endif; ?>

        <?php if (engine_count($this->documentTags)): ?>
            - <?php echo $this->translate("Tags:"); ?> 
            <?php foreach ($this->documentTags as $tag): ?>
                <a href='javascript:void(0);' onclick='javascript:tagViewDocumentAction(<?php echo $tag->getTag()->tag_id; ?>);'>#<?php echo $tag->getTag()->text ?></a>&nbsp;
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

    <div class="seaocore_gutter_view_body" >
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
</div>
