<?php
/**
 * SocialEngine
 *
 * @category   Application_Core
 * @package    User
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: index.tpl 9915 2013-02-15 01:30:19Z alex $
 * @author     John
 */
?>
<div style="padding: 15px;    min-height: 600px;">
<?php echo $this->form;?>
</div>
<style type="text/css">
	.form-wrapper {
		margin: 20px 0;
	}
	.form-element {
		display: flex;
		margin: 10px 0;
	}
	div#to_date-wrapper {
    display: none;
}
	div#to_date-wrapper.active {
    display: block;
}
</style>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

<script type="text/javascript">

	  flatpickr("#to_date", {
	    enableTime: true,
	    dateFormat: "Y-m-d H:i:s", // Format for date and time
	    minDate: "today", // Start from current date
	    maxDate: new Date().fp_incr(5 * 365) // Plus 5 years
	  });

	function ShowUptoField(el) {
		if(el.value == 2){
			document.getElementById('to_date-wrapper').classList.add("active")
		}else{
			document.getElementById('to_date-wrapper').classList.remove("active")
		}
	}
	<?php if ($this->action_type == 2): ?>
		document.getElementById('to_date-wrapper').classList.add("active")
	<?php endif ?>
</script>