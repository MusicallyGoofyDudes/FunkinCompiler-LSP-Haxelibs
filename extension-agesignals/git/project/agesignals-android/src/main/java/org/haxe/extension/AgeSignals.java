package org.haxe.extension;

import android.util.Log;

import com.google.android.play.agesignals.AgeSignalsManager;
import com.google.android.play.agesignals.AgeSignalsManagerFactory;
import com.google.android.play.agesignals.AgeSignalsRequest;
import com.google.android.play.agesignals.AgeSignalsResult;

import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import org.haxe.extension.Extension;
import org.haxe.lime.HaxeObject;

public class AgeSignals extends Extension
{
	private static HaxeObject haxeObject = null;
	private static AgeSignalsManager ageSignalsManager = null;

	public static void init(HaxeObject object)
	{
		haxeObject = object;

		ageSignalsManager = AgeSignalsManagerFactory.create(Extension.mainContext);
	}

	public static void checkAgeSignals()
	{
		AgeSignalsRequest request = AgeSignalsRequest.builder().build();

		Task<AgeSignalsResult> ageSignalsResult = ageSignalsManager.checkAgeSignals(request);

		ageSignalsResult.addOnCompleteListener(new OnCompleteListener<AgeSignalsResult>()
		{
			@Override
			public void onComplete(Task<AgeSignalsResult> task)
			{
				if (task.isSuccessful())
				{
					AgeSignalsResult result = task.getResult();

					Integer lower = result.ageLower();
					Integer upper = result.ageUpper();
					String installId = result.installId();
					Date mostRecentApprovalDate = result.mostRecentApprovalDate();
					Integer userStatus = result.userStatus();

					if (haxeObject != null)
					{
						Object[] args = new Object[5];
						args[0] = lower;
						args[1] = upper;
						args[2] = installId;
						args[3] = mostRecentApprovalDate != null ? new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(mostRecentApprovalDate) : null;
						args[4] = userStatus;
						haxeObject.call("onCheckAgeSignalsSuccess", args);
					}
				}
				else
				{
					if (haxeObject != null)
						haxeObject.call1("onCheckAgeSignalsError", task.getException().toString());
				}
			}
		});
	}
}
