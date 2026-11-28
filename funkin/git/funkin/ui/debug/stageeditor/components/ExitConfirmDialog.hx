package funkin.ui.debug.stageeditor.components;

#if FEATURE_STAGE_EDITOR
import haxe.ui.containers.dialogs.Dialog;

// Build file: haxe.ui.macros.ComponentMacros.build('assets/exclude/ui/editors/stage-editor/dialogs/exit-confirm.xml')
class ExitConfirmDialog extends Dialog
{
  public var onComplete:Void->Void = null;

  override public function new(onComp:Void->Void)
  {
    super();

    onComplete = onComp;

    buttons = DialogButton.CANCEL | '{{Proceed}}';
    defaultButton = '{{Proceed}}';

    destroyOnClose = true;
  }

  override public function validateDialog(button:DialogButton, fn:Bool->Void)
  {
    if (button == '{{Proceed}}' && onComplete != null)
    {
      onComplete();
    }

    fn(true);
  }
}
#end
