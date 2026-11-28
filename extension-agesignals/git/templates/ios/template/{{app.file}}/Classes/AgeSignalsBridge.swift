import Foundation
import UIKit
import DeclaredAgeRange

@objc(AgeSignalsBridge)
public final class AgeSignalsBridge: NSObject
{
	@objc(requestAgeRangeWithGates:completion:)
	public static func requestAgeRange(withGates gates: [NSNumber], completion: @escaping (NSNumber?, NSNumber?, NSError?) -> Void)
	{
		guard #available(iOS 26.0, *) else
		{
			completion(nil, nil, nil);
			return;
		}

		guard gates.count >= 1 && gates.count <= 3
		else
		{
			completion(nil, nil, nil);
			return;
		}

		let values = gates.map { $0.intValue };

		for i in 1..<values.count
		{
			if values[i] <= values[i - 1]
			{
				completion(nil, nil, nil);
				return;
			}
		}

		guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
				let viewController = scene.keyWindow?.rootViewController
		else
		{
			completion(nil, nil, nil);
			return;
		}

		Task
		{
			do
			{
				let response: AgeRangeService.Response;

				switch values.count
				{
					case 1:
						response = try await AgeRangeService.shared.requestAgeRange(ageGates: values[0], in: viewController);
					case 2:
						response = try await AgeRangeService.shared.requestAgeRange(ageGates: values[0], values[1], in: viewController);
					case 3:
						response = try await AgeRangeService.shared.requestAgeRange(ageGates: values[0], values[1], values[2], in: viewController);
					default:
						completion(nil, nil, nil);
						return;
				}

				switch response
				{
					case .sharing(let range):
						completion(range.lowerBound != nil ? NSNumber(value: range.lowerBound!) : nil, range.upperBound != nil ? NSNumber(value: range.upperBound!) : nil, nil);

					case .declinedSharing:
						completion(nil, nil, nil);

					@unknown default:
						completion(nil, nil, nil);
				}
			}
			catch
			{
				if let ageError = error as? AgeRangeService.Error
				{
					switch ageError
					{
						case .notAvailable:
							// Im doing this so its on par with what Android does when this aint avaliable
							completion(nil, nil, nil);
							return;

						default:
							break;
					}
				}

				completion(nil, nil, error as NSError);
			}
		}
	}
}
