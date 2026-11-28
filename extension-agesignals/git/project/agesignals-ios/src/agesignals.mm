#include "agesignalsbridge.hpp"
#include "agesignals.hpp"

#include "agesignalsbridge.hpp"
#include "agesignals.hpp"

void AgeSignals_requestAgeRange(const int *gates, int gateCount, AgeSignalsSuccessCallback onSuccess, AgeSignalsErrorCallback onError)
{
	NSMutableArray<NSNumber *> *gateArray = [NSMutableArray arrayWithCapacity:gateCount];

	for (int i = 0; i < gateCount; i++)
	{
		[gateArray addObject:@(gates[i])];
	}

	[AgeSignalsBridge requestAgeRangeWithGates:gateArray completion:^(NSNumber *lower, NSNumber *upper, NSError *error)
	{
		if (error)
		{
			if (onError)
			{
				char *value = strdup([[NSString stringWithFormat:@"Code: %zd, Description: %@", error.code, error.localizedDescription] UTF8String]);

				dispatch_async(dispatch_get_main_queue(), ^
				{
					if (onError)
						onError(value);

					free(value);
				});
			}

			return;
		}

		dispatch_async(dispatch_get_main_queue(), ^
		{
			if (onSuccess)
			{
				int lowerStorage;
				int upperStorage;

				const int *lowerValue = NULL;
				const int *upperValue = NULL;

				if (lower != nil)
				{
					lowerStorage = lower.intValue;
					lowerValue = &lowerStorage;
				}

				if (upper != nil)
				{
					upperStorage = upper.intValue;
					upperValue = &upperStorage;
				}

				onSuccess(lowerValue, upperValue);
			}
		});
	}];
}