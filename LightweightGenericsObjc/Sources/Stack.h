#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Stack<__covariant ObjectType> : NSObject

- (void)push:(ObjectType)object;
- (ObjectType)pop;
- (ObjectType)peek;
@property (nonatomic, readonly) NSUInteger count;

@end

NS_ASSUME_NONNULL_END