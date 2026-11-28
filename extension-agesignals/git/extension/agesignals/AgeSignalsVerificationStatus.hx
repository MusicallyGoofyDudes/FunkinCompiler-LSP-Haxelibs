package extension.agesignals;

/**
 * The status code reported by the Play Age Signals API.
 * 
 * @see https://developer.android.com/google/play/age-signals/reference/com/google/android/play/agesignals/model/AgeSignalsVerificationStatus
 */
enum abstract AgeSignalsVerificationStatus(Int) from Int to Int
{
	/**
	 * The user is over 18.
	 */
	final VERIFIED:Int = 0;

	/**
	 * The user has a supervised Google Account managed by a parent who sets their age.
	 */
	final SUPERVISED:Int = 1;

	/**
	 * The user has a supervised Google Account, and their supervising parent has not yet approved one or more pending significant changes.
	 */
	final SUPERVISED_APPROVAL_PENDING:Int = 2;

	/**
	 * The user has a supervised Google Account, and their supervising parent denied approval for one or more significant changes.
	 */
	final SUPERVISED_APPROVAL_DENIED:Int = 3;

	/**
	 * The user is not verified or supervised in applicable jurisdictions and regions.
	 */
	final UNKNOWN:Int = 4;

	/**
	 * The user provided their age.
	 */
	final DECLARED:Int = 5;
}
