<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<?php if( engine_count($this->navigation) ): ?>
<div class='seaocore_admin_tabs clr'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render();
    ?>
</div>
<?php endif; ?>

<?php if( engine_count($this->subnavigation) ): ?>
<div class='seaocore_admin_tabs clr'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->subnavigation)->render();
    ?>
</div>
<?php endif; ?>

<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/back_1.png" class="icon" />
<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitepage', 'controller' => 'package', 'action' => 'subscription-templates'), $this->translate('Back to Manage Layout Templates'), array('class'=> 'buttonlink', 'style'=> 'padding-left:0px;')) ?>
<br /><br />

<div class="settings">
  <?php echo $this->form->render($this); ?>
</div>

<script type="text/javascript">
	
_processTemplateForm = {
	previewFlag: false,
	writePreviewFileUrl:  '<?php echo $this->url(array('module' => 'sitepage', 'controller' => 'package', 'action'=>'write-preview-file', 'previewtype' => 'styles'), 'admin_default', true) ?>',
	sb_url: '<?php echo $this->url(array('module' => 'sitepage', 'controller' => 'package', 'action'=>'preview', 'previewtype' => 'styles', 'template_id' => $this->template_id ), 'admin_default', true) ?>',
	hexcolorTonumbercolor: function(hexcolor) {
		var hexcolorAlphabets = "0123456789ABCDEF";
	  var valueNumber = new Array(3);
	  var j = 0;
	  if(hexcolor.charAt(0) == "#")
	    hexcolor = hexcolor.slice(1);
	  hexcolor = hexcolor.toUpperCase();
	  for(var i=0;i<6;i+=2) {
	    valueNumber[j] = (hexcolorAlphabets.indexOf(hexcolor.charAt(i)) * 16) + hexcolorAlphabets.indexOf(hexcolor.charAt(i+1));
	    j++;
	  }
	  return(valueNumber);
	},
	initializeColorPicker: function() {
		var elements = new Array();
	  scriptJquery('.colorPickerElement').each(function(index, item) {
	    var elementExists = document.getElementById('myDemo'+item.id);
			if(elementExists) 
				elementExists.remove();

     	scriptJquery('#'+'inputbox'+item.id).css('backgroundColor', document.getElementById('inputbox'+item.id).value);

	    scriptJquery('#'+'myRainbow'+item.id).minicolors({
	     	format: 'hex',
	     	defaultValue: document.getElementById('inputbox'+item.id).value,
	     	change: function(color) {
	        scriptJquery('#'+'inputbox'+item.id).val(color);
	        scriptJquery('#'+'inputbox'+item.id).css('backgroundColor', color);	
	      }
			});
		});
	},
	preview: function() {
		var formData = {};
    scriptJquery('#addTemplateForm').serializeArray().forEach((item)=>{
      formData[item.name] = item.value;
    });

		delete formData['colorPickerElement'];

		if (_processTemplateForm.previewFlag == false) {
			_processTemplateForm.previewFlag = true;
			_processTemplateForm.setPreviewLoader(_processTemplateForm.previewFlag);
			var content = 'content='+JSON.stringify(formData);
	    	var request = scriptJquery.ajax({
		      'url' : _processTemplateForm.writePreviewFileUrl,
		      'data' : content,
		      'method': 'post',
		      'dataType' : 'json',
		      error: function(text,error) {
						console.warn(error);
					},
		      success : function(responseJSON) {
	      		_processTemplateForm.previewFlag = false;
	      		_processTemplateForm.setPreviewLoader(_processTemplateForm.previewFlag);
		        if (responseJSON.return == '0') 
		          alert(responseJSON.message);
		        else
		          Smoothbox.open(_processTemplateForm.sb_url
		          	// ,{width : 980, height : 400,}
		          	);
			    }
		    });
	    	en4.core.request.send(request);
		}
	},
	attachLoader: function() {
		scriptJquery('#preview').css('display','inline-block');
		var loader_container = document.createElement('div');
		loader_container.style.display = 'inline-block';
		loader_container.innerHTML = '&nbsp;&nbsp; <span id="preview_loader" style="display: none;"> Creating preview ... &nbsp;  &nbsp; <img length="20px" width="20px" style="vertical-align: middle;" src="<?php echo $this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/images/loader.gif'; ?>" ></span>';
		document.getElementById('buttons-element').appendChild(loader_container);
	},
	setPreviewLoader: function(flag) {
		if (flag == true)
			scriptJquery('#preview_loader').css('display','inline-block');
		else
			scriptJquery('#preview_loader').css('display','none');
	}
}
_processTemplateForm.initializeColorPicker();
_processTemplateForm.attachLoader();

</script>