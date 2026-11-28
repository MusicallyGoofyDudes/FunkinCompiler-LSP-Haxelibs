package funkin.ui.debug.stage;

#if FEATURE_STAGE_EDITOR
import flixel.group.FlxGroup;

class StagetoolBar extends FlxGroup
{
  public var icons:Array<StageBuilderState.TOOLS> = [SELECT, MOVE, GRAB, BOYFRIEND];
  public var iconSprs:Array<String> = ['cursorSelect', 'cursorGrab', 'cursorMove', 'toolbarBF'];

  public function new()
  {
    super();
  }
}
#end
