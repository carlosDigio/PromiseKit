#import <Foundation/Foundation.h>
#import <PromiseKit/AnyPromise.h>

NS_ASSUME_NONNULL_BEGIN

// `__AnyPromise` is implemented in the Swift target; this target only knows its shape.
@interface __AnyPromise : NSObject
- (instancetype)initWithResolver:(void (^)(void (^)(id _Nullable)))body;
- (AnyPromise *)__thenOn:(dispatch_queue_t)queue execute:(id _Nullable (^)(id _Nullable))body;
- (AnyPromise *)__catchOn:(dispatch_queue_t)queue execute:(id _Nullable (^)(id _Nullable))body;
- (AnyPromise *)__ensureOn:(dispatch_queue_t)queue execute:(void (^)(void))body;
- (nullable id)__wait;
- (void)__pipe:(void (^)(id _Nullable))to;
@property (nonatomic, readonly, nullable) id __value;
@property (nonatomic, readonly) BOOL __pending;
@end

// Looked up at runtime: referencing the class symbol would make the two targets depend on each other.
#define PMKBox NSClassFromString(@"__AnyPromise")

NS_ASSUME_NONNULL_END
