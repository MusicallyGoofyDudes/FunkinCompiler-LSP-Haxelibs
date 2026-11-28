package extension.agesignals;

/**
 * The result of an age signals check.
 */
class AgeSignalsResult
{
	/**
	 * The (inclusive) lower bound of a supervised user's age range.
	 */
	public final lower:Null<Int>;

	/**
	 * The (inclusive) upper bound of a supervised user's age range.
	 */
	public final upper:Null<Int>;

	/**
	 * An ID assigned to supervised user installs by Google Play, used for the purposes of notifying you of revoked app approval. (available on Android)
	 */
	public final installId:Null<String>;

	/**
	 * The effective from date of the most recent significant change that was approved. (available on Android)
	 */
	public final mostRecentApprovalDate:Null<Date>;

	/**
	 * The user's age verification or supervision status. (available on Android)
	 */
	public final userStatus:Null<AgeSignalsVerificationStatus>;

    @:noCompletion
	private function new(lower:Null<Int>, upper:Null<Int>, installId:Null<String>, mostRecentApprovalDate:Null<Date>,
			userStatus:Null<AgeSignalsVerificationStatus>):Void
	{
		this.lower = lower;
		this.upper = upper;
		this.installId = installId;
		this.mostRecentApprovalDate = mostRecentApprovalDate;
		this.userStatus = userStatus;
	}
}
