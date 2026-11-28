package funkin.data.dialogue;

import funkin.play.cutscene.dialogue.DialogueBox;
import funkin.data.dialogue.DialogueBoxData;
import funkin.util.tools.ISingleton;
import funkin.data.DefaultRegistryImpl;


class DialogueBoxRegistry extends BaseRegistry<DialogueBox, DialogueBoxData, DialogueBoxEntryParams>   implements DefaultRegistryImpl 
{
  public static var instance:DialogueBoxRegistry = new DialogueBoxRegistry();
  /**
   * The current version string for the dialogue box data format.
   * Handle breaking changes by incrementing this value
   * and adding migration to the `migrateDialogueBoxData()` function.
   */
  public static final DIALOGUEBOX_DATA_VERSION:thx.semver.Version = '1.1.0';

  public static final DIALOGUEBOX_DATA_VERSION_RULE:thx.semver.VersionRule = '>=1.0.0 <1.2.0';

  public function new()
  {
    super({
      registryId: 'DIALOGUEBOX',
      dataFilePath: 'gameplay/dialogue/boxes/',
      nestedEntries: true,
      versionRule: DIALOGUEBOX_DATA_VERSION_RULE
    });
  }
}

typedef DialogueBoxEntryParams = Dynamic;
