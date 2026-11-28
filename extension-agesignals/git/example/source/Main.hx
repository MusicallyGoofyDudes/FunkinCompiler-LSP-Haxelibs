package;

import extension.agesignals.AgeSignals;
import extension.agesignals.AgeSignalsResult;

class Main extends lime.app.Application
{
	public override function onWindowCreate():Void
	{
		AgeSignals.onCheckAgeSignalsSuccess.add(function(result:AgeSignalsResult):Void
		{
			trace(result.lower, result.upper, result.installId, result.mostRecentApprovalDate, result.userStatus);
		});

		AgeSignals.onCheckAgeSignalsError.add(function(error:String):Void
		{
			trace(error);
		});

		AgeSignals.init();

		AgeSignals.check([13, 16, 18]);
	}

	public override function render(context:lime.graphics.RenderContext):Void
	{
		switch (context.type)
		{
			case OPENGL, OPENGLES, WEBGL:
				context.webgl.clearColor(0.75, 1, 0, 1);
				context.webgl.clear(context.webgl.COLOR_BUFFER_BIT);
			default:
		}
	}
}
