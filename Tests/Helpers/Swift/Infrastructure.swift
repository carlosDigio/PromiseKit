import Foundation
import PromiseKit

// for BridgingTests.m
@objc(PromiseBridgeHelper) public class PromiseBridgeHelper: NSObject {
    @objc public func bridge1() -> AnyPromise {
        let p = after(.milliseconds(10))
        return AnyPromise(p)
    }
}

enum MyError: Error {
    case PromiseError
}

@objc public class TestPromise626: NSObject {

    @objc public class func promise() -> AnyPromise {
        let promise: Promise<String> = Promise { seal in
            seal.reject(MyError.PromiseError)
        }

        return AnyPromise(promise)
    }
}
