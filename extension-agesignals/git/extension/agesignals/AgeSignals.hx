package extension.agesignals;

import lime.app.Event;
#if android
import lime.system.JNI;
#elseif ios
import cpp.Callable;
import cpp.ConstCharStar;
import cpp.RawConstPointer;
#end

/**
 * A class for managing age signals on mobile platforms, uses `Google Play Age Signals` on `Android` and `DeclaredAgeRange` on `iOS`.
 * 
 * @see https://developer.android.com/google/play/age-signals/overview
 * @see https://developer.apple.com/documentation/declaredagerange
 */
#if ios
@:buildXml("<include name=\"${haxelib:extension-agesignals}/project/agesignals-ios/Build.xml\" />")
@:headerInclude('agesignals.hpp')
#end
class AgeSignals
{
	/**
	 * Dispatched when the age signals request completes successfully.
	 */
	public static final onCheckAgeSignalsSuccess:Event<AgeSignalsResult->Void> = new Event<AgeSignalsResult->Void>();

	/**
	 * Dispatched when an error occurs while requesting age signals.
	 */
	public static final onCheckAgeSignalsError:Event<String->Void> = new Event<String->Void>();

	#if android
	/**
	 * Cache for storing created static JNI method references.
	 */
	@:noCompletion
	private static var staticMethodsCache:Map<String, Dynamic> = [];
	#end

	/**
	 * Initializes the native age signals implementation.
	 *
	 * This only needs to be called once, typically during your application's startup before calling `check()`.
	 *
	 * On Android, this initializes the Google Play Age Signals manager.
	 * 
	 * On iOS, no initialization is currently required.
	 */
	public static function init():Void
	{
		#if android
		final initJNI:Null<Dynamic> = createJNIStaticMethod('org/haxe/extension/AgeSignals', 'init', '(Lorg/haxe/lime/HaxeObject;)V');

		if (initJNI != null)
			initJNI(new AgeSignalsCallbackObject());
		#end
	}

	/**
	 * Requests the user's age range from the native platform.
	 *
	 * On Android, this uses Google Play Age Signals.
	 *
	 * On iOS, this presents Apple's Declared Age Range prompt if necessary and requires between one and three ascending age gates.
	 * 
	 * For example, `[13, 16, 18]` produces the ranges `<13`, `13-15`, `16-17`, and `18+`.
	 *
	 * The result is delivered through `onCheckAgeSignalsSuccess` or `onCheckAgeSignalsError`.
	 *
	 * @param gates The age gate thresholds to use on iOS. Ignored on Android.
	 */
	public static function check(?gates:Array<Int>):Void
	{
		#if android
		final checkAgeSignalsJNI:Null<Dynamic> = createJNIStaticMethod('org/haxe/extension/AgeSignals', 'checkAgeSignals', '()V');

		if (checkAgeSignalsJNI != null)
			checkAgeSignalsJNI();
		#elseif ios
		if (gates != null && gates.length > 0 && gates.length <= 3)
		{
			requestAgeRangeAgeSignals(cpp.Pointer.ofArray(gates).constRaw, gates.length, Callable.fromStaticFunction(AgeSignalsCallbacks.onSuccessAgeSignals), Callable.fromStaticFunction(AgeSignalsCallbacks.onErrorAgeSignals));
		}
		#end
	}

	#if android
	@:noCompletion
	private static function createJNIStaticMethod(className:String, methodName:String, signature:String, cache:Bool = true):Null<Dynamic>
	{
		@:privateAccess
		className = JNI.transformClassName(className);

		final key:String = '$className::$methodName::$signature';

		if (cache && !staticMethodsCache.exists(key))
			staticMethodsCache.set(key, JNI.createStaticMethod(className, methodName, signature));
		else if (!cache)
			return JNI.createStaticMethod(className, methodName, signature);

		return staticMethodsCache.get(key);
	}
	#elseif ios
	@:native('AgeSignals_requestAgeRange')
	@:noCompletion
	extern private static function requestAgeRangeAgeSignals(gates:RawConstPointer<Int>, gateCount:Int,
		onSuccess:cpp.Callable<RawConstPointer<Int>->RawConstPointer<Int>->Void>, onError:Callable<ConstCharStar->Void>):Void;
	#end
}

#if android
@:noCompletion
private class AgeSignalsCallbackObject #if (lime >= "8.0.0") implements JNISafety #end
{
	public function new():Void {}

	@:keep
	#if (lime >= "8.0.0")
	@:runOnMainThread
	#end
	@:access(extension.agesignals.AgeSignalsResult)
	public function onCheckAgeSignalsSuccess(lower:Null<Int>, upper:Null<Int>, installId:Null<String>, mostRecentApprovalDate:Null<String>,
			userStatus:Null<Int>):Void
	{
		if (AgeSignals.onCheckAgeSignalsSuccess != null)
		{
			AgeSignals.onCheckAgeSignalsSuccess.dispatch(new AgeSignalsResult(lower, upper, installId,
				mostRecentApprovalDate != null ? Date.fromString(mostRecentApprovalDate) : null, userStatus));
		}
	}

	@:keep
	#if (lime >= "8.0.0")
	@:runOnMainThread
	#end
	public function onCheckAgeSignalsError(error:String):Void
	{
		if (AgeSignals.onCheckAgeSignalsError != null)
			AgeSignals.onCheckAgeSignalsError.dispatch(error);
	}
}
#end

#if ios
/**
 * Holds the native `DeclaredAgeRange` callbacks.
 */
@:access(extension.agesignals.AgeSignals)
@:unreflective
private class AgeSignalsCallbacks
{
	@:access(extension.agesignals.AgeSignalsResult)
	@:noCompletion
	@:unreflective
	public static function onSuccessAgeSignals(lower:RawConstPointer<Int>, upper:RawConstPointer<Int>):Void
	{
		if (AgeSignals.onCheckAgeSignalsSuccess != null)
			AgeSignals.onCheckAgeSignalsSuccess.dispatch(new AgeSignalsResult(lower != null ? lower[0] : null, upper != null ? upper[0] : null, null, null, null));
	}

	@:noCompletion
	@:unreflective
	public static function onErrorAgeSignals(error:ConstCharStar):Void
	{
		if (AgeSignals.onCheckAgeSignalsError != null)
			AgeSignals.onCheckAgeSignalsError.dispatch((error : String));
	}
}
#end
