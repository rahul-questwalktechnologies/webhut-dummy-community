 
<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/admin/documentimport.css'); ?>
<script type="text/javascript">
	var submit = false;
	function manageSubmit() {
		scriptJquery('#create_file').submit();
		setTimeout(function(){ parent.Smoothbox.close(); }, 2500);
	}

</script>
<div class = "settings">
<?php
    echo $this->form->render($this);  
?>
</div>