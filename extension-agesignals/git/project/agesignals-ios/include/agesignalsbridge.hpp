#pragma once

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface AgeSignalsBridge : NSObject

+ (void)requestAgeRangeWithGates:(NSArray<NSNumber *> *)gates
                      completion:(void (^)(NSNumber * _Nullable lowerBound,
                                           NSNumber * _Nullable upperBound,
                                           NSError * _Nullable error))completion;

@end

NS_ASSUME_NONNULL_END
