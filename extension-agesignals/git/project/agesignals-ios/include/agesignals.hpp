#pragma once

typedef void (*AgeSignalsSuccessCallback)(const int *lower, const int *upper);
typedef void (*AgeSignalsErrorCallback)(const char *error);

void AgeSignals_requestAgeRange(const int *gates, int gateCount, AgeSignalsSuccessCallback onSuccess, AgeSignalsErrorCallback onError);
